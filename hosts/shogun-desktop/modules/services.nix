{config, pkgs, ... }:

{
    services = {
        dbus.enable = true;
        picom.enable = true;
		openssh.enable = true;

        xserver = {
            enable = true;
            videoDrivers = ["nvidia"];
            xkb.layout = "pt";
            xkb.variant = "";
        };

        sunshine = {
            enable = true;
            autoStart = true;
            capSysAdmin = true;
            openFirewall = true;
        };
	};
}