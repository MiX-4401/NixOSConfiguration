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

    config = {

        # Install support for games
        home.packages = lib.mkIf config.noctalia.bundles.gaming.enable [
            wineWow64Packages.full      # Wine support
            winetricks                  # Wine support
        ];  

        # Install games
        home.packages = lib.mkIf config.noctalia.bundles.gaming.games [
            modrinth-app                # Minecraft client
            sauerbraten                 # Awesome game
            mindustry                   # Another awesome game
            supertuxkart                # Another other awesome game
        ];  
    };
}