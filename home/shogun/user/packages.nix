{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    fastfetch
    vscode
    firefox
    wineWowPackages.waylandFull
    winetricks
    obsidian
    libreoffice
    prismlauncher
    spotify
    (discord.override {withVencord = true;})
    xwayland-satellite
  ];
}