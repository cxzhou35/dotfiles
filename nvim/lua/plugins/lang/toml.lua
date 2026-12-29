local cache = require("util.json_schema")
local catalog_key = "f6c331111c3dbf4da601b1da5a14bb49b3f362f0" -- SHA-1 of the catalog URL below

-- Taplo 0.10 reads its catalog before LSP settings arrive and rejects SchemaStore's new $schema URL.
local function seed_catalog(dir)
  local schemas = {}
  for _, schema in ipairs(require("schemastore").json.schemas()) do
    local patterns = {}
    for _, glob in ipairs(schema.fileMatch or {}) do
      if vim.endswith(glob, ".toml") then
        table.insert(patterns, vim.startswith(glob, "**/") and glob or "**/" .. glob)
      end
    end
    if #patterns > 0 then
      table.insert(schemas, { name = schema.name, url = schema.url, fileMatch = patterns })
    end
  end
  -- Taplo stores expiration as a UTC ordinal date followed by time and offset.
  local t = os.date("!*t", os.time() + cache.ttl)
  local catalog = {
    url = "https://www.schemastore.org/api/json/catalog.json",
    expires_by = { t.year, t.yday, t.hour, t.min, t.sec, 0, 0, 0, 0 },
    value = { ["$schema"] = "https://json.schemastore.org/schema-catalog.json", schemas = schemas },
  }
  cache.store(dir .. "/" .. catalog_key, vim.json.encode(catalog))
end

local function read_schema(path)
  local ok, body = pcall(vim.fn.readblob, path)
  if ok then
    local valid, entry = pcall(vim.json.decode, body)
    if valid and type(entry) == "table" and cache.cacheable(entry.url) and entry.value ~= nil and entry.expires_by then
      return body
    end
  end
end

-- The native cache includes local files and signed URLs. Only carry public HTTPS entries across sessions.
local function copy_schemas(src, dst, fresh)
  for name, kind in vim.fs.dir(src) do
    if kind == "file" and #name == 40 and name:match("^%x+$") and not fresh[name] then
      local path = src .. "/" .. name
      local body = read_schema(path)
      if body then
        cache.store(dst .. "/" .. name, body)
        fresh[name] = os.time() - vim.fn.getftime(path) < cache.ttl
      end
    end
  end
end

local function prepare_cache(params)
  local dir = vim.fn.tempname()
  local saved = vim.fn.stdpath("cache") .. "/taplo"
  local fresh = { [catalog_key] = true }
  seed_catalog(dir)
  copy_schemas(saved, dir, fresh)
  params.initializationOptions = vim.tbl_extend("force", params.initializationOptions or {}, { cachePath = dir })
  vim.api.nvim_create_autocmd("VimLeavePre", {
    once = true,
    callback = function()
      copy_schemas(dir, saved, fresh)
    end,
  })
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      taplo = {
        mason = vim.fn.executable("taplo") == 0,
        before_init = prepare_cache,
        root_dir = function(buf, on_dir)
          on_dir(
            vim.fs.root(buf, { ".taplo.toml", "taplo.toml", ".git" }) or vim.fs.dirname(vim.api.nvim_buf_get_name(buf))
          )
        end,
        settings = { schema = { catalogs = {}, cache = { diskExpiration = cache.ttl } } },
      },
    },
  },
}
