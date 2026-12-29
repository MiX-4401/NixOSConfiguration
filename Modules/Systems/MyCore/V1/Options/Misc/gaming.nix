{ lib, config, ... }:

{
    # Enable gaming support
    options.MyCore.misc.gaming = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable gaming support";
        };

        enableModrinth = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable support for Modrinth";
        };
    };

    config = lib.mkIf config.MyCore.misc.gaming.enable {

        # General support
        hardware.graphics.enable = true;                                # Enable hardware acceleration (64bit)
        hardware.graphics.enable32Bit = true;                           # Enable hardware acceleration (32bit)
        
        # Steam support
        programs.steam.enable = true;                                   # Install and setup Steam
        programs.steam.localNetworkGameTransfers.openFirewall = true;   # Install and enable Steam local network transfers for game updates/downloads 
        programs.steam.remotePlay.openFirewall = true;                  # Enable remotely play support
        programs.gamescope.enable = true;                               # Enable and install Steam GameScope technology for particular games which kinda need it

        # Modrinth support
        programs.nix-ld.enable = config.MyCore.misc.gaming.enableModrinth; # Support for Modrinth-App for Minecraft
    };
}