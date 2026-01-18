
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

	### MOVE THIS TO HOME/USER
		environment.variables={
			NIXPKGS_ALLOW_UNFREE = "1";
			NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM = "1";
			GDK_GL = "gles";
			__GLX_VENDOR_LIBRARY_NAME = "nvidia";
			LIBVA_DRIVER_NAME = "nvidia";
			NIXOS_OZONE_WL = "1";
			XDG_SESSION_TYPE = "wayland";
			WLR_NO_HARDWARE_CURSORS = "1";
		};

    #system.autoUpgrade = {
	#	enable = true;
	#	channel = "https://nixos.org/channels/nixos-24.11";
	#};

    system.stateVersion = "24.11";
}
