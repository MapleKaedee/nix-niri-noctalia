# Symlinked dotfiles and shell packages for the user
{ config, pkgs, globals, ... }:

let
  linkConfig = subpath: config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesRoot}/config/${subpath}";
in
{
  home.packages = with pkgs; [
    oh-my-zsh
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-completions
  ];

   programs.git = {
     enable = true;
     settings.user.name = globals.username;
     settings.user.email = "maplemepuruu@gmail.com";
   };

  home.file.".zshrc".source = linkConfig "zsh/.zshrc";
  home.file.".claude/settings.json".source = linkConfig "claude-code/settings.json";
  xdg.configFile."fish".source = linkConfig "fish";
  xdg.configFile."kitty".source = linkConfig "kitty";
  xdg.configFile."fastfetch".source = linkConfig "fastfetch";
}
