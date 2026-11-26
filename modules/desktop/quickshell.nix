{pkgs, config, ...}:
let
    quickshellConfig = "${config.home.homeDirectory}/dotfiles/config/quickshell";
in 
{
    home.packages = with pkgs; [
        quickshell
        jq #json parser
        util-linux #calender
    ];
    xdg.configFile."quickshell" = {
        source = config.lib.file.mkOutOfStoreSymlink quickshellConfig;
    };
}
