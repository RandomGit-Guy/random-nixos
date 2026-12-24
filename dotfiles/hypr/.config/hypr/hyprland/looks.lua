-- LOOKS --

hl.config({
  general = {
    gaps_in  = 5,
    gaps_out = 10,

    border_size = 2,

    col = {
      active_border   = "#4c566a",
      inactive_border = "#4c566a",
    },

    resize_on_border = false,
    allow_tearing = false,
  },

  decoration = {
    rounding       = 10,
    rounding_power = 2,

    active_opacity   = 1,
    inactive_opacity = 1,

    shadow = {
      enabled      = false;
      range        = 3,
      render_power = 4,
      color        = "#000000",
    },

    blur = {
      enabled   = false,
      size      = 10,
      passes    = 3,
      vibrancy  = 0.1696,
    },
  },
})
