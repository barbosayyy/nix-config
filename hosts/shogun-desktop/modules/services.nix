{ config, pkgs, ... }:

{
  services = {
    dbus.enable = true;
    picom.enable = true;
    openssh.enable = true;

    xserver = {
      enable = true;
      videoDrivers = ["nvidia"];
      xkb.layout = "us";
      xkb.variant = "intl";
    };

    sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;
    };

    displayManager = {
      ly = {
          enable = true;
      };
    };
  };
}