{pkgs, ...}:
{
    stylix.targets.vesktop.enable = true;
    
    home.packages = [
        (pkgs.discord.override { withOpenASAR = false; })
    ];

    programs.vesktop = {
        enable = true;
    };
    xdg.desktopEntries = {
        discord = {
            name = "Discord";
            exec = "vesktop %U";
            icon = "discord"; # This uses the official Discord icon
            genericName = "Internet Messenger";
            categories = [ "Network" "InstantMessaging" "Chat" ];
            terminal = false;
            settings = {
                StartupWMClass = "vesktop"; # Helps Hyprland group the window correctly
            };
        };
        vesktop = {
            name = "Vesktop";
            exec = "vesktop %U";
            noDisplay = true;
        };
    };
}
