{pkgs, ...}:
{
    home.packages = [
        pkgs.tidal-hifi
    ];
    xdg.desktopEntries = {
        tidal-hifi = {
            name = "Tidal";
            exec = "tidal-hifi --no-sandbox";
            icon = "tidal-hifi";
            genericName = "Music Stream";
            categories = ["AudioVideo" "Audio" "Music" "Network"];
        };
    };
}
