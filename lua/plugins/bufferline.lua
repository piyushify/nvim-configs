return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = {
      "nvim-tree/nvim-web-devicons"
    },

    config = function()
      vim.opt.termguicolors = true

      require("bufferline").setup({
        options = {
          mode = "buffers",
          diagnostics = "nvim_lsp",
          always_show_bufferline = true,
        },
      })

      vim.keymap.set("n","<Tab>","<cmd>BufferLineCycleNext<CR>")
      vim.keymap.set("n","<S-Tab>","<cmd>BufferLineCyclePrev<CR>")
      vim.keymap.set("n","<leader>x","<cmd>bdelete<CR>")
      vim.keymap.set("n","<leader>b","<cmd>BufferLinePick<CR>")
    end,
  },
}
