require('lazyload').on_vim_enter(function()
  vim.api.nvim_create_user_command("VimPackUpdate", function()
    vim.pack.update()
  end, { desc = "nvim: pack update" })

  vim.keymap.set('n', '<leader>vpu', "<cmd>VimPackUpdate<cr>", { desc = "nvim: pack update" })
end)
