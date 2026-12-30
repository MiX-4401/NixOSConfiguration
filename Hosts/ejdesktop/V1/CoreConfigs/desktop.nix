{ config, ... }:

{
   config.noctalia.other.defaultApplications.browser = "zen-browser";
    config.noctalia.bundles.extra.enable = false;
    config.noctalia.bundles.gaming.enable = true;
    config.noctalia.bundles.gaming.games = true;
    config.noctalia.bundles.office.enable = true;
    config.noctalia.bundles.social.enable = true;
    config.noctalia.bundles.desktop.enable = true;
    config.noctalia.bundles.troubleshooting.enable = true;
    config.noctalia.hyprland.monitors = [ 
        { output = "HDMI-A-1"; mode = "1920x1080@75"; position = "auto"; scale = 1.2; } 
        { output = "DP-1"; mode = "1920x1080@144"; position = "0x0"; scale = 1.2; }
    ];
    config.noctalia.hyprland.layout = "dwindle";
    config.noctalia.hyprland.sensitivity = -1.0;
    config.noctalia.hyprland.scrollFactor = 1.0;
    config.noctalia.packages.git.enable = true;
    # config.noctalia.packages.git.username = ""
    config.noctalia.packages.git.email = "";
}