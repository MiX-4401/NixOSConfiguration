{ lib, config, pkgs, ... }:

{
    options.noctalia.bundles.gaming.enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Set the package bundle containing software relating to gaming";
    };

    config = lib.mkIf config.noctalia.bundles.gaming.enable {
        home.packages = with pkgs; [
            modrinth-app
            wineWow64Packages.full
            winetricks
            sauerbraten
            mindustry
        ];  
    };
}