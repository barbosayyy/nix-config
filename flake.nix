{
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
        home-manager.url = "github:nix-community/home-manager/release-24.11";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... }@inputs:
    let
        lib = nixpkgs.lib;
        system = "x86_64-linux";
        pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
            config.allowUnsupportedSystem = true;
        };

        unstable = import nixpkgs-unstable {
            inherit system;
            config.allowUnfree = true;
	        config.allowUnsupportedSystem = true;
        };
    in {
        nixosConfigurations.shogun-desktop = lib.nixosSystem {
            inherit system;
            inherit pkgs;
            modules = [
                ./hosts/shogun-desktop/shogun-desktop.nix
                home-manager.nixosModules.home-manager
                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;
                    home-manager.users.shogun = import ./home/shogun/shogun.nix;
                    home-manager.extraSpecialArgs = {
                        inherit unstable;
                        inherit pkgs;
                        inherit inputs;
                    };
                }
            ];
        };
    };
}
