return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'saghen/blink.cmp'
  },
  config = function()
    -- Keymaps for every attached LSP, buffer-local
    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(ev)
        local opts = { buffer = ev.buf }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
        vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, opts)
      end,
    })

    -- Capabilities for every server
    vim.lsp.config('*', {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    -- Lua
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          diagnostics = { globals = { 'vim' } },
          telemetry = { enable = false },
        },
      },
    })

    -- C / C++ / CUDA
    -- Flags come from compile_commands.json (searched upward, incl. build/)
    -- and from a project-level .clangd (e.g. torch include paths).
    vim.lsp.config('clangd', {
      cmd = { "clangd", "--background-index", "--header-insertion=never" },
    })

    -- LaTeX prose checking
    vim.lsp.config('ltex_plus', {
      filetypes = { "tex", "latex", "bib", "markdown" },
      settings = {
        ltex = {
          enabled = { "tex", "latex", "bib", "markdown" },
          language = "en-US",
          additionalRules = { enablePickyRules = true },
          latex = { commandExtensions = "all" },
        },
      },
    })

    -- Servers with no overrides just need enabling
    vim.lsp.enable({
      'pylsp', 'lua_ls', 'rust_analyzer', 'ts_ls', 'cssls', 'tailwindcss',
      'gopls', 'clangd', 'eslint', 'texlab', 'ltex_plus',
    })
  end
}
