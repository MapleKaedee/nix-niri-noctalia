{
  description = "syrup NixOS system + home-manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    niri.url = "github:sodiboo/niri-flake";

    noctalia.url = "github:noctalia-dev/noctalia-shell";
  };

  outputs = inputs@{ nixpkgs, home-manager, niri, noctalia, ... }:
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
