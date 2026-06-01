return {
  {
    "neovim/nvim-lspconfig",
    version = "~2.0", 
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim"
    },
    config = function()
      vim.cmd('syntax enable')
      vim.o.syntax = 'on'
      
      local capabilities = vim.lsp.protocol.make_client_capabilities()

      require('mason').setup()
      local mason_lspconfig = require 'mason-lspconfig'
      mason_lspconfig.setup {
          ensure_installed = { 
            "pyright",
            "ts_ls",
            "clangd",
            "omnisharp",
            "lua_ls",
            "html",
            "cssls",
            "jsonls"
          }
      }
      
      local lspconfig = require("lspconfig")
      
      lspconfig.pyright.setup {
          capabilities = capabilities,
      }
      lspconfig.lua_ls.setup {
          capabilities = capabilities,
      }
      lspconfig.ts_ls.setup {
          capabilities = capabilities,
      }
      lspconfig.clangd.setup {
          capabilities = capabilities,
      }
      lspconfig.omnisharp.setup {
          capabilities = capabilities,
      }
      lspconfig.html.setup {
          capabilities = capabilities,
      }
      lspconfig.cssls.setup {
          capabilities = capabilities,
      }
      lspconfig.jsonls.setup {
          capabilities = capabilities,
      }
    end
  },
}
