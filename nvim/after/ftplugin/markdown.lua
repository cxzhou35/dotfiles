-- Neovim 0.13 registers normal-mode heading cleanup in both markdown.vim and markdown.lua.
-- Keep the Lua cleanup and the Vimscript visual mappings when FileType runs again.
local undo = vim.b.undo_ftplugin or ""
local vim_cleanup = "|sil! nunmap <buffer> [[|sil! nunmap <buffer> ]]"
local lua_cleanup = 'sil! exe "nunmap <buffer> ]]" | sil! exe "nunmap <buffer> [["'
if undo:find(lua_cleanup, 1, true) then
  vim.b.undo_ftplugin = undo:gsub(vim.pesc(vim_cleanup), "", 1)
end
