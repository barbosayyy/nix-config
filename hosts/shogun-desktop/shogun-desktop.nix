
# Desktop system config

{ config, lib, pkgs, ... }: 
{
	imports = [
		./hardware-configuration.nix
		./modules
	];

	system.tools.nixos-option.enable = true;

	console = {
		keyMap = "pt-latin9";
		useXkbConfig = true;
	};

    system.stateVersion = "24.11";
}
