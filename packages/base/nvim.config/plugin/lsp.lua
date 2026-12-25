require('lazyload').on_vim_enter(function()
  vim.pack.add({
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/williamboman/mason.nvim',
    'https://github.com/mason-org/mason-lspconfig.nvim',
    'https://github.com/RubixDev/mason-update-all',
  })

  require('mason').setup()

  vim.keymap.set('n', '<leader>M', '<cmd>Mason<cr>', { desc = 'mason' })

  -- astro_ls and typescript 7 don't get along
  local typescript_root = vim.fn.system({ 'mise', 'where', 'npm:typescript@6.0.3' }):gsub('%s+$', '')
  vim.lsp.config('astro', {
    cmd = { 'mise', 'x', 'npm:@astrojs/language-server@2.16.13', '--', 'astro-ls', '--stdio' },
    before_init = function(_, config)
      config.init_options.typescript.tsdk = typescript_root .. '/node_modules/typescript/lib'
    end,
  })
  vim.lsp.enable('astro')

  require('mason-lspconfig').setup({
    automatic_enable = {
      exclude = { 'astro' },
    },
    ensure_installed = {
      'bashls',
      'clangd',
      'cmake',
      'cssls',
      'docker_language_server',
      'golangci_lint_ls',
      'gopls',
      'html',
      'jdtls',
      'jsonls',
      -- managing kotlin_lsp externally:
      -- 'kotlin_lsp',
      'lua_ls',
      'markdown_oxide',
      'pylsp',
      -- 'rubocop',
      'ruby_lsp',
      'rust_analyzer',
      -- 'sorbet',
      -- 'standardrb',
      'tailwindcss',
      'taplo',
      'templ',
      'ts_ls',
      'yamlls',
      'zls',
    },
  })

  -- godot lsp config
  local port = os.getenv 'GDScript_Port' or '6005'
  local cmd = vim.lsp.rpc.connect('127.0.0.1', tonumber(port))

  local server_pipe_path = vim.fn.getcwd() .. '/server.pipe'

  vim.lsp.config('gdscript', {
    enabled = true,
    cmd = cmd,
    filetypes = { 'gdscript' },
    workspace_required = true,
    root_markers = { 'project.godot' },
    on_attach = function()
      local is_server_running = vim.uv.fs_stat(server_pipe_path)
      if not is_server_running then
        vim.fn.serverstart(server_pipe_path)
      end
    end,
  })
  vim.lsp.enable('gdscript');

  -- kotlin lsp config
  vim.lsp.config('kotlin_lsp', {
    cmd = { 'kotlin-lsp', '--stdio' },
    filetypes = { 'kotlin' },
    root_markers = { 'settings.gradle', 'settings.gradle.kts', 'pom.xml', 'build.gradle', 'build.gradle.kts', 'workspace.json' },
  })
  vim.lsp.enable('kotlin_lsp')

  require('mason-update-all').setup()

  vim.lsp.codelens.enable(true)

  vim.keymap.set("n", "gl", vim.lsp.codelens.run, { desc = "LSP CodeLens Action" })

  vim.keymap.set("n", "grf", function()
    vim.lsp.buf.format { async = true }
  end, { desc = "LSP Format Document" })

  vim.keymap.set("n", "g.", function()
    vim.lsp.buf.code_action()
  end, { desc = "LSP Code Action" })

  vim.keymap.set("n", "grh", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
  end, { desc = "Toggle LSP Inlay Hints" })

  vim.api.nvim_create_user_command("LspInfo", function()
    vim.cmd("checkhealth vim.lsp")
  end, { desc = "Show LSP Info" })

  vim.api.nvim_create_user_command("LspLog", function()
    local log_path = vim.lsp.log.get_filename()
    vim.cmd("tabnew | edit " .. log_path)
  end, { desc = "Show LSP Log" })

  vim.api.nvim_create_user_command("LspLogClear", function()
    local log_path = vim.lsp.log.get_filename()
    local log_file = io.open(log_path, "w")
    if log_file then
      log_file:close()
      -- vim.notify("LSP log file cleared: " .. log_path, vim.log.levels.INFO)
    else
      vim.notify("Failed to clear LSP log file: " .. log_path, vim.log.levels.ERROR)
    end
  end, { desc = "Clear log file" })

  -- clear LSP logs on startup
  vim.cmd("LspLogClear")
end)
