{
  description = "syrup NixOS system + home-manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    niri.url = "github:sodiboo/niri-flake";

    noctalia.url = "github:noctalia-dev/noctalia-shell";

    chaotic.url = "github:chaotic-cx/nyx";
    chaotic.inputs.nixpkgs.follows = "nixpkgs";
  };

  nixConfig = {
    extra-substituters = [ "https://nyx-cache.chaotic.cx/" ];
    extra-trusted-public-keys = [ "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk=" ];
  };

  outputs = inputs@{ nixpkgs, home-manager, niri, noctalia, chaotic, ... }:
    let
      globals = rec {
        username = "kaede";
        hostname = "syrup";
        dotfilesRoot = "/home/${username}/nnn";
      };
    in
    {
      nixosConfigurations.${globals.hostname} = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit globals inputs; };
        modules = [
          ./configuration.nix
          niri.nixosModules.niri
          noctalia.nixosModules.default
          chaotic.nixosModules.default
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit globals; };
            home-manager.backupFileExtension = "backup";
            home-manager.overwriteBackup = true;
            home-manager.sharedModules = [ noctalia.homeModules.default ];
            home-manager.users.${globals.username} = import ./home.nix;
          }
        ];
      };
    };
}
