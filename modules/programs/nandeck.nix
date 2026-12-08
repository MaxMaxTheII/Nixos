
{ pkgs, ... }:

let
  wine = pkgs.wineWow64Packages.stableFull;

  nandeck = pkgs.writeShellScriptBin "nandeck" ''
    set -euo pipefail

    APP_DIR="$HOME/Applications/nandeck"
    PREFIX="$HOME/.local/share/wine/nandeck"

    mkdir -p "$APP_DIR" "$PREFIX"

    # Find an existing installation
    EXE=$(find "$APP_DIR" -iname nandeck.exe -print -quit || true)

    # Download nanDECK if missing
    if [ -z "$EXE" ]; then
      echo "Downloading nanDECK..."

      TMP=$(mktemp -d)
      trap 'rm -rf "$TMP"' EXIT

      ${pkgs.curl}/bin/curl -fL \
        "https://nandeck.com/download/548/" \
        -o "$TMP/nandeck.zip"

      ${pkgs.unzip}/bin/unzip -o \
        "$TMP/nandeck.zip" -d "$APP_DIR"

      EXE=$(find "$APP_DIR" -iname nandeck.exe -print -quit)

      if [ -z "$EXE" ]; then
        echo "Error: nandeck.exe not found in downloaded archive."
        exit 1
      fi
    fi

    # Install the Wine compatibility DLL if needed
    DLL_DIR="$(dirname "$EXE")"

    if [ ! -f "$DLL_DIR/FONTSUB.DLL" ]; then
      echo "Downloading nanDECK Wine compatibility files..."

      TMP=$(mktemp -d)
      trap 'rm -rf "$TMP"' EXIT

      ${pkgs.curl}/bin/curl -fL \
        "https://www.nand.it/nandeck/nandeck_wine.zip" \
        -o "$TMP/wine.zip"

      ${pkgs.unzip}/bin/unzip -o \
        "$TMP/wine.zip" -d "$TMP/wine"

      DLL=$(find "$TMP/wine" -iname FONTSUB.DLL -print -quit)

      if [ -n "$DLL" ]; then
        cp "$DLL" "$DLL_DIR/"
      fi
    fi

    # Launch with its own Wine environment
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
}
