local wezterm = require("wezterm")

-- Cargamos el esquema de colores oficial de Rosé Pine (variante main / oscura)
local colors = wezterm.color.get_builtin_schemes()["rose-pine"]

-- Mejoramos el contraste de la selección (por defecto usa el mismo color que el fondo)
colors.selection_bg = "#403d52"
colors.selection_fg = "#e0def4"

-- Paleta Rosé Pine (main)
local rp = {
    base = "#191724",
    surface = "#1f1d2e",
    overlay = "#26233a",
    muted = "#6e6a86",
    subtle = "#908caa",
    text = "#e0def4",
    iris = "#c4a7e7",
    foam = "#9ccfd8",
}

-- 1. Colores de la barra de pestañas
colors.tab_bar = {
    background = rp.surface,
    active_tab = {
        bg_color = rp.base,
        fg_color = rp.text,
    },
    inactive_tab = {
        bg_color = rp.surface,
        fg_color = rp.muted,
    },
    inactive_tab_hover = {
        bg_color = rp.overlay,
        fg_color = rp.subtle,
    },
    new_tab = {
        bg_color = rp.surface,
        fg_color = rp.muted,
    },
    new_tab_hover = {
        bg_color = rp.overlay,
        fg_color = rp.subtle,
    },
}

return {
    -- ==========================================
    -- RENDIMIENTO Y ACELERACIÓN POR HARDWARE
    -- ==========================================
    front_end = "OpenGL",

    -- ==========================================
    -- TEMA ROSÉ PINE (oscuro)
    -- ==========================================
    colors = colors,
    
    -- Aseguramos que el fondo no tenga transparencia (para que no se vea gris)
    window_background_opacity = 1.0,

    -- ==========================================
    -- CONFIGURACIÓN GENERAL
    -- ==========================================
    default_prog = { "/usr/bin/fish" },

    window_close_confirmation = 'AlwaysPrompt',
    
    use_fancy_tab_bar = true,

    line_height = 1.1,
    
    window_decorations = "RESIZE",
    -- ==========================================
    -- COLORES DEL MARCO (Aquí es donde va ahora)
    -- ==========================================
    window_frame = {
        active_titlebar_bg = rp.surface,
        inactive_titlebar_bg = rp.surface,
        active_titlebar_fg = rp.text,
        inactive_titlebar_fg = rp.muted,
        button_bg = rp.surface,
        button_fg = rp.subtle,
        button_hover_bg = rp.overlay,
        button_hover_fg = rp.text,
    },

    window_padding = {
        left = 10,
        right = 10,
        top = 10,
        bottom = 10,
    },

    font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Regular" }),
    font_size = 12.0,
    harfbuzz_features = { "calt=1", "clig=1", "liga=1" },

    font_rules = {
        {
            italic = true,
            intensity = "Normal",
            font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Regular", style = "Normal" }),
        },
        {
            italic = true,
            intensity = "Bold",
            font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Bold", style = "Normal" }),
        },
    },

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
