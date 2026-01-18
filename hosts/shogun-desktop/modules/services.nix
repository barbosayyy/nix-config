{config, pkgs, ... }:

{
    services = {
        dbus.enable = true;
        picom.enable = true;
		openssh.enable = true;

        xserver = {
            enable = true;
            videoDrivers = ["nvidia"];
            layout = "pt";
            xkbVariant = "";
            displayManager.gdm.enable = true;
            desktopManager.gnome.enable = true;
        };
	};
}