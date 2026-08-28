# System-wide installed packages
{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    claude-code
    git
    curl
    wget
    zed-editor
    os-prober
    grub2
    asusctl
    proton-vpn
    kitty
    nautilus
    brave
    python3
    go
    rustc
    cargo
    nodejs
    fastfetch
    gh
  ];
}
