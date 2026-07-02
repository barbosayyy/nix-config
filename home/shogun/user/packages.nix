{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    fastfetch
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