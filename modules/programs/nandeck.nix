
{ pkgs, ... }:

let
  wine = pkgs.wineWow64Packages.stableFull;

  nandeck = pkgs.writeShellScriptBin "nandeck" ''
    set -euo pipefail

    APP_DIR="$HOME/Applications/nandeck"
    PREFIX="$HOME/.local/share/wine/nandeck"

    mkdir -p "$APP_DIR" "$PREFIX"

    # Download nanDECK if missing
    EXE=$(find "$APP_DIR" -iname nanDECK.exe -print -quit || true)

    if [ -z "$EXE" ]; then
      echo "Downloading nanDECK..."

      TMP=$(mktemp -d)
      trap 'rm -rf "$TMP"' EXIT

      ${pkgs.curl}/bin/curl -fL \
        "https://nandeck.com/download/548/" \
        -o "$TMP/nandeck.zip"

      ${pkgs.unzip}/bin/unzip -o \
        "$TMP/nandeck.zip" -d "$APP_DIR"

      EXE=$(find "$APP_DIR" -iname nanDECK.exe -print -quit)

      if [ -z "$EXE" ]; then
        echo "Error: nanDECK.exe not found."
        exit 1
      fi
    fi

    # Check for optional Wine compatibility DLL
    DLL_DIR="$(dirname "$EXE")"

    if [ ! -f "$DLL_DIR/FONTSUB.DLL" ]; then
      echo "FONTSUB.DLL is missing."
      echo "Skipping optional compatibility download."
      echo "nanDECK will be started without it."
    fi

    # Launch nanDECK
    export WINEPREFIX="$PREFIX"

    exec ${wine}/bin/wine "$EXE" "$@"
  '';

in
{
  home.packages = with pkgs; [
    wine
    winetricks
    bottles
    nandeck
  ];
    xdg.desktopEntries = {
        tidal-hifi = {
            name = "Nandeck";
            exec = "nandeck";
        };
    };

}

