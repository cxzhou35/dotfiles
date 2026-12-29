local uv = vim.uv
local ttl = 7 * 24 * 60 * 60

local function valid(body)
  local ok, schema = pcall(vim.json.decode, body)
  return ok and (type(schema) == "boolean" or (type(schema) == "table" and not vim.islist(schema)))
end

-- Only publish complete responses, even when multiple editors share the cache.
local function store(path, body)
  uv.fs_mkdir(vim.fs.dirname(path), 448) -- 0700
  local fd, tmp = uv.fs_mkstemp(path .. ".XXXXXX")
  if not fd then
    return
  end
  local written = uv.fs_write(fd, body, 0)
  if not uv.fs_close(fd) or written ~= #body or not uv.fs_rename(tmp, path) then
    uv.fs_unlink(tmp)
  end
end

return function(_, params)
  local url = type(params) == "table" and params[1] or params
  if type(url) ~= "string" or not url:match("^https://") then
    return nil, { code = vim.lsp.protocol.ErrorCodes.InvalidParams, message = "Expected an HTTPS schema URL" }
  end

  -- Avoid persisting authenticated or signed URLs.
  local path = not url:find("[?@]") and (vim.fn.stdpath("cache") .. "/schemas/" .. vim.fn.sha256(url) .. ".json")
  local stat = path and uv.fs_stat(path)
  local cached
  if stat and stat.type == "file" then
    local ok, body = pcall(vim.fn.readblob, path)
    if ok and valid(body) then
      if os.time() - stat.mtime.sec < ttl then
        return body
      end
      cached = body
    end
  end

  -- LSP request handlers run in a coroutine. Only a cache miss needs to wait.
  local co = not cached and coroutine.running()
  local function failure(message)
    return nil, { code = vim.lsp.protocol.ErrorCodes.InternalError, message = message }
  end
  local function complete(result)
    if result.code == 0 and path and valid(result.stdout) then
      store(path, result.stdout)
    end
    if co then
      if result.code == 0 then
        coroutine.resume(co, result.stdout)
      else
        coroutine.resume(co, failure("Schema download failed (curl " .. result.code .. ")"))
      end
    end
  end

  local cmd =
    { "curl", "-qfsSLg", "--compressed", "--proto", "=https", "--max-time", "20", "--max-filesize", "16777216", url }
  local ok = pcall(vim.system, cmd, {}, vim.schedule_wrap(complete))
  if cached then
    return cached
  end
  if not ok then
    return failure("Could not start curl")
  end
  return coroutine.yield()
end
