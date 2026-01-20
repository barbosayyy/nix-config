{ config, pkgs, ... }:

{
  networking = {
    hostName = "shogun-desktop";
    networkmanager.enable = true;
  };
}