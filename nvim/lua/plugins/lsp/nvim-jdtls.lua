return {
  "mfussenegger/nvim-jdtls",
  ft = { "java" },

  config = function()
    local jdtls = require("jdtls")
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    local on_attach = function(_, bufnr)
      local opts = { buffer = bufnr }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)

      -- Extra Java goodies
      vim.keymap.set("n", "<leader>oi", jdtls.organize_imports, opts)
      vim.keymap.set("n", "<leader>ev", jdtls.extract_variable, opts)
      vim.keymap.set("n", "<leader>ec", jdtls.extract_constant, opts)
      vim.keymap.set("v", "<leader>em", [[<Esc><Cmd>lua require('jdtls').extract_method(true)<CR>]], opts)
    end

    local root_markers = {
      ".git",
      "mvnw",
      "gradlew",
      "pom.xml",
      "build.gradle",
    }

    local root_dir = require("jdtls.setup").find_root(root_markers)
    if not root_dir then
      return
    end

    local workspace_dir = vim.fn.stdpath("data") ..
      "/jdtls-workspace/" ..
      vim.fn.fnamemodify(root_dir, ":p:h:t")

    local config = {
      cmd = {
        "jdtls",
        "-data", workspace_dir,
      },
      root_dir = root_dir,
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        java = {
          format = {
            enabled = true,
          },
        },
      },
    }

    jdtls.start_or_attach(config)
  end,
}
