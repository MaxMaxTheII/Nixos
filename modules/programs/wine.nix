{ pkgs, config, ... }:

{
  home.packages = with pkgs; [
    wineWow64Packages.stableFull
    winetricks
    bottles
  ];

  home.sessionVariables = {
    WINEPREFIX = "${config.home.homeDirectory}/.local/share/wine/default";
  };
}

