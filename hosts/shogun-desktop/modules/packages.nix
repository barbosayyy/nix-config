{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libevdev
    kbd
    wget
    ripgrep
    htop
    xdg-desktop-portal-gtk
    xdg-desktop-portal-wlr
  ];
}
