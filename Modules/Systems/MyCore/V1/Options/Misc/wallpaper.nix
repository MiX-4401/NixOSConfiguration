{ lib, config, ... }:

{
    options = {
        MyCore.misc.wallpaper.filename = lib.mkOption {
            type = lib.types.str;
            default = "rainworld2.png";
            description = "Set wallpaper for Hyprland and Stylix";
        };
    };
}