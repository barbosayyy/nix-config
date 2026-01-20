{
    home.sessionVariables = {
        MOZ_ENABLE_WAYLAND= "1";
        NIXPKGS_ALLOW_UNFREE = "1";
        NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM = "1";
        GDK_GL = "gles";
        __GLX_VENDOR_LIBRARY_NAME = "nvidia";
        LIBVA_DRIVER_NAME = "nvidia";
        NIXOS_OZONE_WL = "1";
        GTK_USE_PORTAL = "1";
        GTK_CSD = "0";
        WLR_NO_HARDWARE_CURSORS = "1";
        NIXOS_XDG_OPEN_USE_PORTAL = "1";
        XDG_SESSION_TYPE = "wayland";
        XDG_CURRENT_DESKTOP = "Hyprland";
        XDG_SESSION_DESKTOP = "Hyprland";
        XDG_CACHE_HOME = "\${HOME}/.cache";
        XDG_CONFIG_HOME = "\${HOME}/.config";
        XDG_DATA_HOME = "\${HOME}/.local/share";
    };
}