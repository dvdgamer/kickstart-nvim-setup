local ok, luasnip = pcall(require, "luasnip")
if not ok then
  return
end

local group = vim.api.nvim_create_augroup("luasnip-unlink", { clear = true })
vim.api.nvim_create_autocmd("InsertLeave", {
  group = group,
  callback = function()
    local node = luasnip.session.current_nodes[vim.api.nvim_get_current_buf()]
    if node and not luasnip.session.jump_active then
      luasnip.unlink_current()
    end
  end,
})