local function apply_metallic_highlights()
  local ok, colors = pcall(function()
    return require("evergarden").colors()
  end)
  if not ok then
    return
  end

  local highlights = {
    BufferLineBackground = { fg = colors.subtext0, bg = colors.mantle },
    BufferLineBufferSelected = { fg = colors.text, bg = colors.surface0, bold = true },
    BufferLineBufferVisible = { fg = colors.subtext1, bg = colors.mantle },
    BufferLineFill = { bg = colors.crust },
    BufferLineIndicatorSelected = { fg = colors.snow, bg = colors.surface0 },
    BufferLineSeparator = { fg = colors.crust, bg = colors.mantle },
    BufferLineSeparatorSelected = { fg = colors.crust, bg = colors.surface0 },
    BufferLineTabSelected = { fg = colors.text, bg = colors.surface0, bold = true },
    BlinkCmpDoc = { fg = colors.text, bg = colors.surface0 },
    BlinkCmpDocBorder = { fg = colors.overlay2, bg = colors.surface0 },
    BlinkCmpMenu = { fg = colors.text, bg = colors.surface0 },
    BlinkCmpMenuBorder = { fg = colors.overlay2, bg = colors.surface0 },
    BlinkCmpMenuSelection = { fg = colors.text, bg = colors.surface1, bold = true },
    Comment = { fg = colors.overlay2, italic = false },
    CurSearch = { fg = colors.crust, bg = colors.blue, bold = true },
    CursorLine = { bg = colors.mantle },
    CursorLineNr = { fg = colors.snow, bg = colors.mantle, bold = true },
    EndOfBuffer = { fg = colors.base, bg = colors.base },
    FloatBorder = { fg = colors.overlay2, bg = colors.surface0 },
    FloatTitle = { fg = colors.snow, bg = colors.surface0, bold = true },
    LazyButton = { fg = colors.subtext1, bg = colors.surface0 },
    LazyButtonActive = { fg = colors.text, bg = colors.surface1, bold = true },
    LazyNormal = { fg = colors.text, bg = colors.base },
    LineNr = { fg = colors.overlay0, bg = colors.base },
    NormalFloat = { fg = colors.text, bg = colors.surface0 },
    Pmenu = { fg = colors.text, bg = colors.surface0 },
    PmenuSbar = { bg = colors.mantle },
    PmenuSel = { fg = colors.text, bg = colors.surface1, bold = true },
    PmenuThumb = { bg = colors.surface2 },
    Search = { fg = colors.crust, bg = colors.snow, bold = true },
    SignColumn = { bg = colors.base },
    SnacksFooter = { fg = colors.subtext1, bg = colors.surface0 },
    SnacksInputBorder = { fg = colors.overlay2, bg = colors.surface0 },
    SnacksInputNormal = { fg = colors.text, bg = colors.surface0 },
    SnacksInputTitle = { fg = colors.snow, bg = colors.surface0, bold = true },
    SnacksNormal = { fg = colors.text, bg = colors.base },
    SnacksNormalNC = { fg = colors.subtext0, bg = colors.crust },
    SnacksPicker = { fg = colors.text, bg = colors.surface0 },
    SnacksPickerBorder = { fg = colors.overlay2, bg = colors.surface0 },
    SnacksPickerListCursorLine = { bg = colors.surface1 },
    SnacksPickerSearch = { fg = colors.crust, bg = colors.blue, bold = true },
    SnacksPickerTitle = { fg = colors.snow, bg = colors.surface0, bold = true },
    SnacksTitle = { fg = colors.snow, bg = colors.surface0, bold = true },
    SnacksWinBar = { fg = colors.snow, bg = colors.surface0, bold = true },
    SnacksWinBarNC = { fg = colors.subtext0, bg = colors.mantle },
    SnacksWinSeparator = { fg = colors.surface2, bg = colors.base },
    StatusLine = { fg = colors.text, bg = colors.surface0 },
    StatusLineNC = { fg = colors.subtext0, bg = colors.mantle },
    TabLine = { fg = colors.subtext0, bg = colors.mantle },
    TabLineFill = { bg = colors.crust },
    TabLineSel = { fg = colors.text, bg = colors.surface1, bold = true },
    Visual = { bg = colors.surface1 },
    WhichKeyBorder = { fg = colors.overlay2, bg = colors.surface0 },
    WhichKeyNormal = { fg = colors.text, bg = colors.surface0 },
    WhichKeyTitle = { fg = colors.snow, bg = colors.surface0, bold = true },
    WinSeparator = { fg = colors.surface2, bg = colors.base },
  }

  for group, spec in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

return {
  {
    "everviolet/nvim",
    name = "evergarden",
    lazy = false,
    priority = 1000,
    opts = {
      theme = {
        variant = "winter",
        accent = "blue",
      },
      editor = {
        completion = { color = "surface0" },
        float = {
          color = "surface0",
          solid_border = true,
        },
        override_terminal = true,
        sign = { color = "none" },
        transparent_background = false,
      },
      style = {
        incsearch = { "bold" },
        keyword = { "bold" },
        search = { "bold" },
      },
      color_overrides = {
        aqua = "#9dbab8",
        base = "#141a20",
        blue = "#aabdcf",
        crust = "#0b1014",
        mantle = "#10161b",
        overlay0 = "#596774",
        overlay1 = "#71818d",
        overlay2 = "#8b9ba7",
        snow = "#cbdee8",
        subtext0 = "#9faeb8",
        subtext1 = "#bcc9d1",
        surface0 = "#1e2830",
        surface1 = "#2d3943",
        surface2 = "#40505b",
        text = "#eef4f7",
        yellow = "#c9b07b",
      },
      integrations = {
        blink_cmp = true,
        gitsigns = true,
        which_key = true,
      },
    },
    config = function(_, opts)
      local evergarden = require("evergarden")
      local group = vim.api.nvim_create_augroup("metallic_evergarden", { clear = true })

      evergarden.setup(opts)
      vim.opt.winborder = "rounded"

      vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        pattern = "evergarden",
        callback = apply_metallic_highlights,
      })

      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "VeryLazy",
        callback = apply_metallic_highlights,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "evergarden",
    },
  },
}
