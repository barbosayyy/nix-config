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
        };

        sunshine = {
            enable = true;
            autoStart = true;
            capSysAdmin = true;
            openFirewall = true;
        };
	};
}