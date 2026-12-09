{pkgs, config, ...}:
let
    quickshellConfig = "${config.home.homeDirectory}/dotfiles/config/quickshell";
    themeDir = "${config.home.homeDirectory}/.local/state/quickshell";

    c = config.lib.stylix.colors.withHashtag;

    themeQml = pkgs.writeText "Theme.qml" ''
        pragma Singleton
        import QtQuick

        QtObject {
            readonly property color background: "${c.base00}"
            readonly property color surface: "${c.base01}"
            readonly property color surfaceVariant: "${c.base02}"

            readonly property color text: "${c.base05}"
            readonly property color textMuted: "${c.base04}"

            readonly property color red: "${c.base08}"
            readonly property color orange: "${c.base09}"
            readonly property color yellow: "${c.base0A}"
            readonly property color green: "${c.base0B}"
            readonly property color cyan: "${c.base0C}"
            readonly property color blue: "${c.base0D}"
            readonly property color purple: "${c.base0E}"

            readonly property color primary: "${c.base0D}"
            readonly property color secondary: "${c.base0E}"
            readonly property color accent: "${c.base0C}"
            readonly property color border: "${c.base02}"
        }
    '';

in 
{
    qt.enable = true;
    home.packages = with pkgs; [
        quickshell
        kdePackages.qtdeclarative
        jq #json parser
        util-linux #calender
    ];
    xdg.configFile."quickshell" = {
        source = config.lib.file.mkOutOfStoreSymlink quickshellConfig;
    };
    home.activation.generateQuickshellTheme =
        config.lib.dag.entryAfter [ "writeBoundary" ] ''
            $DRY_RUN_CMD mkdir -p "${themeDir}"
            $DRY_RUN_CMD rm -f "${themeDir}/Theme.qml"
            $DRY_RUN_CMD rm -f "${quickshellConfig}/Theme.qml"
            $DRY_RUN_CMD cp ${themeQml} "${themeDir}/Theme.qml"
            $DRY_RUN_CMD ln -sfn "${themeDir}/Theme.qml" "${quickshellConfig}/Theme.qml"
            if [ ! -e "${quickshellConfig}/.qmlls.ini" ]; then
                $DRY_RUN_CMD touch "${quickshellConfig}/.qmlls.ini"
            fi
        '';
}
