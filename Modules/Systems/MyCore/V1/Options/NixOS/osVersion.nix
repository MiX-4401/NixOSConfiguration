{ lib, config, ... }:

{
    options.MyCore.nixos.osVersion = lib.mkOption {
        type = lib.types.str;
        default = "26.11";
        description = "Set the NixOS version";
    };

    config = {
        system.stateVersion = config.MyCore.nixos.osVersion;
    };
}