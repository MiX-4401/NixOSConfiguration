{ lib, config, pkgs, ... }:

{
    options.noctalia.bundles.gaming = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Set the package bundle containing software relating to gaming";
        };

        games = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Install some additional games";
        };
    };

    config = lib.mkMerge [
        {

            # Install support for games
            home.packages = lib.mkIf config.noctalia.bundles.gaming.enable [
                pkgs.wineWow64Packages.full      # Wine support
                pkgs.winetricks                  # Wine support
            ];  
        }

        # Install games
        (lib.mkIf config.noctalia.bundles.gaming.games {
            home.packages =  [
                pkgs.modrinth-app                # Minecraft client
                pkgs.sauerbraten                 # Awesome game
                pkgs.mindustry                   # Another awesome game
                pkgs.supertuxkart                # Another other awesome game
            ];
        })
    ];  
}