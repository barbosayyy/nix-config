{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libevdev
    kbd
		htop
		neofetch
		dunst
		wget
		vscode
		brave
		vesktop
		wineWowPackages.waylandFull
		winetricks
    ripgrep
  ];
}
