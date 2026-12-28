{ config, ... }:

{
    # noctalia.other options
    noctalia.other.defaultApplications.browser = "zen.desktop";
    
    # noctalia.packages options
    noctalia.packages.git.enable = true;
    noctalia.packages.git.username = "MiX4401";
    noctalia.packages.git.email = "ej.radford@outlook.com.au";

    # noctalia.packages.hyprland.monitors = [ 
    #     { output = "HDMI-A-1"; mode = "1920x1080@75"; position = "auto"; scale = 1.2; } 
    #     { output = "DP-1"; mode = "1920x1080@144"; position = "0x0"; scale = 1.2; }
    # ];
    noctalia.packages.hyprland.layout = "dwindle";
    noctalia.packages.hyprland.sensitivity = 0.0;
    noctalia.packages.hyprland.scrollFactor = 0.7;
    
    # noctalia.bundles options
    noctalia.bundles.office.enable   = false; 
    noctalia.bundles.desktop.enable  = true; 
    noctalia.bundles.gaming.enable   = false; 
    noctalia.bundles.extra.enable    = true; 
    noctalia.bundles.social.enable   = false; 
    noctalia.bundles.troubleshooting.enable = true;
}