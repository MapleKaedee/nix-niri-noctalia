# Enable the Noctalia shell at the system level
{ pkgs, inputs, ... }:
{
  nixpkgs.overlays = [ inputs.noctalia.overlays.default ];

  programs.noctalia = {
    enable = true;
    package = pkgs.noctalia;
    recommendedServices.enable = true;
  };
}
