# System user account and default shell
{ pkgs, globals, ... }:
{
  users.users.${globals.username} = {
    isNormalUser = true;
    description = globals.username;
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
    ];
  };

  programs.zsh.enable = true;
  programs.fish.enable = true;

  environment.sessionVariables = {
    ZSH = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
    ZSH_AUTOSUGGESTIONS = "${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh";
    ZSH_SYNTAX_HIGHLIGHTING = "${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh";
    ZSH_COMPLETIONS_FPATH = "${pkgs.zsh-completions}/share/zsh/site-functions";
  };
}
