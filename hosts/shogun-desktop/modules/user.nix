{ config, pkgs, ... }:

{
  users.users.shogun = {
    isNormalUser = true;
    openssh.authorizedKeys.keys = [];
    extraGroups = [ 
			"wheel"
			"networkmanager" 
		];
		shell = pkgs.zsh;
  };
}
