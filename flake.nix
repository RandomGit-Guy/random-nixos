{
  description = "random-nixos";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    preservation = {
      url = "github:nix-community/preservation";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    {
      nixosConfigurations = {

        # Default
        default = inputs.nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/default/configuration.nix

            inputs.disko.nixosModules.disko
            #./hosts/default/disko.nix

            inputs.preservation.nixosModules.default
            #./hosts/default/preservation.nix

            inputs.home-manager.nixosModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.randomguy = import ./hosts/default/home.nix;
            }
          ];
        };

        # Laptop
        laptop = inputs.nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/laptop/configuration.nix

            inputs.disko.nixosModules.disko
            #./hosts/laptop/disko.nix

            inputs.preservation.nixosModules.default
            #./hosts/laptop/preservation.nix

            inputs.home-manager.nixosModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.randomguy = import ./hosts/laptop/home.nix;
            }
          ];
        };
      };
    };
}
