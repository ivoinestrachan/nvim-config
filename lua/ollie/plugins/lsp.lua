return {
  {
    "neovim/nvim-lspconfig",
    version = "~2.0", 
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim"
    },
    config = function()
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      -- capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

      require('mason').setup()
      local mason_lspconfig = require 'mason-lspconfig'
      mason_lspconfig.setup {
          ensure_installed = { "pyright" }
      }
      
      local lspconfig = require("lspconfig")
      
      lspconfig.pyright.setup {
          capabilities = capabilities,
      }
      lspconfig.lua_ls.setup {
          capabilities = capabilities,
      }
      -- lspconfig.rust_analyzer.setup {
      --     capabilities = capabilities,
      -- }
    end
  },
}
