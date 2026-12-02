
{ pkgs, ... }:

let
  curseforge = pkgs.writeShellScriptBin "curseforge" ''
    APPIMAGE="$HOME/CurseForge/curseforge-latest-linux.AppImage"

    if [ ! -f "$APPIMAGE" ]; then
      echo "CurseForge AppImage not found: $APPIMAGE"
      exit 1
    fi

    exec ${pkgs.appimage-run}/bin/appimage-run "$APPIMAGE" "$@"
  '';
in
{
  environment.systemPackages = [
    curseforge
    pkgs.appimage-run
  ];
}

