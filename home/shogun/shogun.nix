{ config, pkgs, unstable, ... }:
{

    imports = [
        ./user
    ];

    services.dunst.enable = true;
    #services.cliphist.enable = true;

    home.username = "shogun";
    home.homeDirectory = "/home/shogun";
    home.stateVersion = "24.11";
}
