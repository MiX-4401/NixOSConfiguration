{ pkgs, lib, config, ... }:

{
    options.MyCore.nix.flatpak.enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Enable Flatpak";
    };

    config = {
        services.flatpak.enable = config.MyCore.nix.flatpak.enable;
    };
}