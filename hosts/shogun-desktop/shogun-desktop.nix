# Desktop system config

{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  system.tools.nixos-option.enable = true;

  console = {
    useXkbConfig = true;
  };

  system.stateVersion = "24.11";
}
