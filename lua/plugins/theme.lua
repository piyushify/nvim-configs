return {
  "diegoulloao/neofusion.nvim",
  priority = 1000,
  config = function()
    require("neofusion").setup({
      transparent_mode = true,
    })
    vim.cmd.colorscheme("neofusion")
    local groups = {
      "Normal",
      "NormalNC",
      "NormalFloat",
      "CursorLine",
      "CursorLineNr",
      "StatusLine",
      "StatusLineNC",
      "TabLine",
      "TabLineFill",
      "TabLineSel",
      "WinSeperator",
      "SignColumn",
      "FoldColumn",
      "LineNr",
      "EndOfBuffer",
      "Pmenu",
      "PmenuSel",
      "FloatBorder",
    }
    for _, group in ipairs(groups) do
      vim.api.nvim_set_hl(0, group, { bg = "NONE" })
    end
  end,
}
