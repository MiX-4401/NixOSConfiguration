{ lib, config, ... }:

{
    options.MyCore.nixos.garbageCollection = {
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
            automatic = config.MyCore.nixos.garbageCollection.enable;
            dates = config.MyCore.nixos.garbageCollection.period;
            options = "--delete-older-than 14d";
        };
    };
}
