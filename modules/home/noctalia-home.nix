# Noctalia config and wallpaper directory for the user
{ config, pkgs, lib, globals, ... }:

let
  linkConfig = subpath: config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesRoot}/config/${subpath}";

  wallpaperDir = "${globals.dotfilesRoot}/collection";

  noctaliaTomlPython = pkgs.python3.withPackages (ps: [ ps.tomli-w ]);
in
{
  programs.noctalia = {
    enable = true;
    package = pkgs.noctalia;
  };

  xdg.configFile."noctalia".source = linkConfig "noctalia";

  home.activation.noctaliaWallpaperDir = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${noctaliaTomlPython}/bin/python3 - "${wallpaperDir}" <<'PYEOF'
    import os
    import sys
    import tomllib
    import tomli_w

    directory = sys.argv[1]
    state_file = os.path.expanduser("~/.local/state/noctalia/settings.toml")

    os.makedirs(os.path.dirname(state_file), exist_ok=True)

    data = {}
    if os.path.exists(state_file):
        with open(state_file, "rb") as f:
            data = tomllib.load(f)

    data.setdefault("wallpaper", {})["directory"] = directory

    tmp_file = state_file + ".tmp"
    with open(tmp_file, "wb") as f:
        tomli_w.dump(data, f)
    os.replace(tmp_file, state_file)
    PYEOF
  '';
}
