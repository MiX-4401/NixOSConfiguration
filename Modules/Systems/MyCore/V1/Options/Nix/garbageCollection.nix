{ lib, config, ... }:

{
    options.MyCore.nix.garbageCollection = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Enable garbage collection";
        };

        period = lib.mkOption {
            type = lib.types.str;
            default = "weekly";
            description = "Period for garbage colection. Default is weekly";
        };
    };

    config = {

        # Garbage collection
        nix.gc = {
            automatic = config.MyCore.nix.garbageCollection.enable;
            dates = config.MyCore.nix.garbageCollection.period;
            options = "--delete-older-than 14d";
        };
    };
}
