{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    hyprpaper
    kitty
    libnotify
    wlogout
    wl-clipboard
    wofi
    waybar
    hyprshot
  ];
}