return {
  {
    "lambdalisue/fern.vim",

    keys = {
      {
        "<leader>f",
        ":Fern . -drawer -width=16 -toggle -reveal=% -keep<CR>",
      },
    
    },

    config = function()

      vim.g["fern#default_hidden"] = 0
      vim.g["fern#renderer"] = "default"
      vim.g["fern#renderer#default#collapsed_symbol"] = "› "
      vim.g["fern#renderer#default#expanded_symbol"] = "⌄ "
      vim.g["fern#renderer#default#leading"] = " "
      vim.g["fern#renderer#default#leaf_symbol"] = "-"

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "fern",

        callback = function()
          local map = vim.keymap.set
          local opts = { buffer = true, silent = true }

          vim.wo.number = false
          vim.wo.relativenumber = false
          vim.wo.signcolumn = "no"
          vim.wo.foldcolumn = "0"
          vim.wo.cursorline = true
          vim.wo.list = false
          vim.opt_local.list = false

          map("n", "<Right>", "<Plug>(fern-action-open-or-enter)", opts)
          map("n", "<Left>", "<Plug>(fern-action-leave)", opts)
          map("n", "gg", "gg", opts)
          map("n", "G", "G", opts)
          map("n", "R", "<Plug>(fern-action-reload)", opts)
          map("n", "H", ":FernDohidden:toggle<CR>)", opts)
          map("n", "n", "<Plug>(fern-action-new-file)", opts)
          map("n", "N", "<Plug>(fern-action-new-dir)", opts)
          map("n", "x", "<Plug>(fern-action-remove)", opts)
          map("n", "t", "<Plug>(fern-action-open:tabedit)", opts)
          map("n", "q", ":q<CR>", opts)
        end,
      })
    end,
  },
}
