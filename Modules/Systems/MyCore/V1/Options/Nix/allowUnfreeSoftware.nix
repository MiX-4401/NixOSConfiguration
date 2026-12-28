{ pkgs, lib, config, ... }:

{
    options.MyCore.nix.allowUnfreeSoftware = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Allow unfree software";
    };

    config = {
        nixpkgs.config.allowUnfree = config.MyCore.nix.allowUnfreeSoftware;
    };
}
