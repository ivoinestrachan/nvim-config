return {
  "nvim-treesitter/nvim-treesitter",
  event = { "BufReadPre", "BufNewFile" },
  build = ":TSUpdate",
  main = "nvim-treesitter",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  opts = {
    auto_install = true,
    highlight = {
      enable = true,
    },
    indent = {
      enable = true,
    },
    incremental_selection = {
      enable = true,
    },
  },
  config = function(_, opts)
    -- Setup basic treesitter config with highlighting enabled
    require("nvim-treesitter.configs").setup(opts)

    -- Configure autotag
    require("nvim-ts-autotag").setup()

    -- Ensure parsers are installed
    local parsers = { "yaml", "bash", "lua", "vim", "dockerfile", "gitignore", "query", "vimdoc", "c", "ocaml" }
    for _, parser in ipairs(parsers) do
      vim.cmd("TSInstall! " .. parser)
    end

    -- Setup incremental selection keymaps
    vim.keymap.set("n", "<C-space>", function()
      require("nvim-treesitter.incremental_selection").init_selection()
    end, { desc = "Init TS selection" })
    vim.keymap.set("x", "<C-space>", function()
      require("nvim-treesitter.incremental_selection").node_incremental()
    end, { desc = "Increment TS node" })
    vim.keymap.set("x", "<bs>", function()
      require("nvim-treesitter.incremental_selection").node_decremental()
    end, { desc = "Decrement TS node" })
  end,
}
