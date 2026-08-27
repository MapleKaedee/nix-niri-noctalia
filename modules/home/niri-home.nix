# Symlinked Niri config for the user
{ config, lib, globals, ... }:

let
  linkConfig = subpath: config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesRoot}/config/${subpath}";
in
{
  xdg.configFile."niri-config".enable = lib.mkForce false;
  xdg.configFile."niri".source = linkConfig "niri";
}
