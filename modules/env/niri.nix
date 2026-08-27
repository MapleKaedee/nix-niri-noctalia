# Enable the Niri compositor at the system level
{ inputs, ... }:
{
  programs.niri.package = inputs.niri.packages.x86_64-linux.niri-unstable;

  programs.niri.enable = true;
}
