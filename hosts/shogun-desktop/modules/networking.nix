{ config, pkgs, ... }:

{
  networking.hostName = "shogun-desktop";
  networking.networkmanager.enable = true;
}