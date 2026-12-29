-- Reuse heading motions in Visual mode until Neovim provides them (neovim/neovim#43471).
for _, key in ipairs({ "[[", "]]" }) do
  local motion = vim.fn.maparg(key, "n", false, true)
  if motion.buffer == 1 and motion.callback and vim.fn.maparg(key, "x", false, true).buffer ~= 1 then
    vim.keymap.set("x", key, motion.callback, { buffer = true, desc = motion.desc })
    vim.b.undo_ftplugin = vim.b.undo_ftplugin .. "\n xunmap <buffer> " .. key
  end
end
