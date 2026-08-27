# home-manager configuration entrypoint
{ globals, ... }:

{
  imports = [
    ./modules/home/dotfiles-home.nix
    ./modules/home/cursor-home.nix
    ./modules/home/niri-home.nix
    ./modules/home/noctalia-home.nix
  ];

  home.username = globals.username;
  home.homeDirectory = "/home/${globals.username}";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
