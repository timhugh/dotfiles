local bujo_edit_file = function(cmd)
  local output = vim.fn.system(cmd)
  if vim.v.shell_error ~= 0 then
    vim.notify("bujo: failed to run cmd '" .. cmd .. "': " .. output, vim.log.levels.ERROR)
    return
  end

  vim.cmd("edit " .. output)
end

local get_current_bujo_buffer = function()
  local current_buffer = vim.api.nvim_buf_get_name(0)
  if current_buffer == "" then
    vim.notify("bujo: current buffer is not a bujo spread", vim.log.levels.ERROR)
    return nil
  end
  return current_buffer
end

local subcommands = {
  spread = {
    impl = function(args, _)
      local cmd = args[1]
      if cmd == "current" then
        bujo_edit_file("bujo spread current")
      elseif cmd == "next" then
        bujo_edit_file("bujo spread next")
      elseif cmd == "previous" then
        bujo_edit_file("bujo spread previous")
      elseif cmd == "forward" then
        local current_buffer = get_current_bujo_buffer()
        if current_buffer then
          bujo_edit_file("bujo spread next " .. current_buffer)
        end
      elseif cmd == "backward" then
        local current_buffer = get_current_bujo_buffer()
        if current_buffer then
          bujo_edit_file("bujo spread previous " .. current_buffer)
        end
      else
        vim.notify("bujo: unknown spread command '" .. cmd .. "'", vim.log.levels.ERROR)
      end
    end,
  },
}

vim.api.nvim_create_user_command("Bujo", function(opts)
  local fargs = opts.fargs
  local subcmd_key = fargs[1]
  local subcmd = subcommands[subcmd_key]

  if not subcmd then
    vim.notify("bujo: unknown command " .. (subcmd_key or ""), vim.log.levels.ERROR)
    return
  end

  local subcmd_args = vim.list_slice(fargs, 2, #fargs)
  subcmd.impl(subcmd_args, opts)
end, {
  nargs = "+",
  desc = "bujo",
})

vim.keymap.set("n", "<leader>bb", "<cmd>Bujo spread current<cr>", { desc = "bujo: current spread" })
vim.keymap.set("n", "<leader>bn", "<cmd>Bujo spread next<cr>", { desc = "bujo: next spread" })
vim.keymap.set("n", "<leader>bp", "<cmd>Bujo spread next<cr>", { desc = "bujo: previous spread" })
