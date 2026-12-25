-- -----------------------------------------------------
-- General window decoration
-- name: "Default"
-- -----------------------------------------------------

hl.config({
    decoration = {
        rounding = 10,
        active_opacity = 1.0,
        inactive_opacity = 0.99,
        fullscreen_opacity = 1.0,
        rounding_power = 2,

        shadow = {
            enabled = true,
            range = 32,
            render_power = 2,
            color = "rgba(00000050)",
        },

        blur = {
            enabled   = false,
            size      = 5,
            passes    = 5,
            new_optimizations = on,
            ignore_opacity = true,
            xray = true,
            vibrancy  = 0.05,
            vibrancy_darkness = 0.9,
        },
    },
})
