return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup {
        ensure_installed = { "lua_ls", "ts_ls", "angularls", "html", "cssls" },
      }
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require "lspconfig"
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      lspconfig.lua_ls.setup {
        capabilities = capabilities,
      }
      lspconfig.ts_ls.setup {
        capabilities = capabilities,
        root_dir = lspconfig.util.root_pattern("package.json", "tsconfig.json", ".git"),
        init_options = {
          preferences = {
            disableSuggestions = true,
          },

          maxTsServerMemory = 4096, -- give tsserver more memory if you have RAM
          -- 🚫 prevent auto-typing acquisition from node_modules
          disableAutomaticTypingAcquisition = true,
        },
      }
      lspconfig.html.setup {
        capabilities = capabilities,
      }

      lspconfig.angularls.setup {
        cmd = {
          "ngserver",
          "--stdio",
          "--tsProbeLocations",
          "",
          "--ngProbeLocations",
          "--tsProbeLocations",
        },
        filetypes = { "typescript", "html", "htmlangular" },

        capabilities = capabilities,
        root_dir = lspconfig.util.root_pattern("angular.json", "project.json"),
      }
      lspconfig.cssls.setup {}
      lspconfig.jdtls.setup {
        cmd = { "jdtls" },
        root_dir = lspconfig.util.root_pattern(".git", "mvnw", "gradlew", "pom.xml", "build.gradle"),
        filetypes = { "java" },
      }
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
