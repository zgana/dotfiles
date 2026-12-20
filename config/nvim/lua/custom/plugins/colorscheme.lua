local cslike = function(name)
  return { name, version = false, lazy = false, priority = 1000 }
end

return {
  cslike("ellisonleao/gruvbox.nvim"),
  cslike("sainnhe/everforest"),
  cslike("rebelot/kanagawa.nvim"),
  cslike("savq/melange-nvim"),
  cslike("dgox16/oldworld.nvim"),
  cslike("mellow-theme/mellow.nvim"),
  {
    "Aejkatappaja/cendre",
    version = false,
    lazy = false,
    priority = 1000,
    config = function()
      require("cendre").setup({
        background = "medium", -- "hard" | "medium" | "soft"
        italic_virtual_text = false,
      })
    end,
  },

  -- catppuccin rename catppuccin on the fly so it isn't called "nvim"
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
}
