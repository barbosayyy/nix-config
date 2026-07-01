{ config, pkgs, unstable, ... }:

{
    home.packages = with pkgs; [
        neofetch
        vscode
        firefox
        vesktop
        wineWowPackages.waylandFull
        winetricks
        obsidian
        libreoffice
        prismlauncher
        spotify
    ];
}