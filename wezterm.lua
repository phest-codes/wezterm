local wezterm = require("wezterm")
-- Cargamos el plugin de Rose Pine
local theme = wezterm.plugin.require("https://github.com/neapsix/wezterm").main

return {
    -- Especifica el shell predeterminado
    default_prog = { "/usr/bin/fish" },

    -- APLICACIÓN DEL TEMA ROSÉ PINE (Plugin)
    colors = theme.colors(),
    window_frame = theme.window_frame(),

    -- MEJORAS DE VENTANA Y BORDE
    window_decorations = "RESIZE", -- Quita la barra de título gris de Linux Mint
    window_padding = {
        left = 2,
        right = 2,
        top = 0,
        bottom = 0,
    },

    -- CONFIGURACIÓN DE FUENTE (Fira Code + Ligaduras)
    font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Regular" }),
    font_size = 12.0,
    harfbuzz_features = { "calt=1", "clig=1", "liga=1" },

    -- DESHABILITAR CURSIVA (Mantenido de tu config anterior)
    font_rules = {
        {
            italic = true,
            intensity = "Normal",
            font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Regular" }),
        },
        {
            italic = true,
            intensity = "Bold",
            font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Bold" }),
        },
    },

    use_fancy_tab_bar = true,

    -- ATAJOS DE TECLADO (Mantenidos exactamente igual)
    keys = {
        {
            key = "c",
            mods = "CTRL",
            action = wezterm.action_callback(function(window, pane)
                local selection = window:get_selection_text_for_pane(pane)
                if selection and selection ~= "" then
                    window:perform_action(wezterm.action.CopyTo("Clipboard"), pane)
                else
                    window:perform_action(wezterm.action.SendKey({ key = "c", mods = "CTRL" }), pane)
                end
            end),
        },
        {
            key = "v",
            mods = "CTRL",
            action = wezterm.action.PasteFrom("Clipboard"),
        },
        { key = "c", mods = "CTRL|SHIFT", action = wezterm.action.CopyTo("Clipboard") },
        { key = "v", mods = "CTRL|SHIFT", action = wezterm.action.PasteFrom("Clipboard") },
        { key = "t", mods = "CTRL", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
        { key = "w", mods = "CTRL", action = wezterm.action.CloseCurrentTab({ confirm = true }) },
        { key = "n", mods = "SHIFT|CTRL", action = wezterm.action.ToggleFullScreen },
    },
}
