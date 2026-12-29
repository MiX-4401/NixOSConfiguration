{ lib, config, ... }:

{
    options.MyCore.misc.wallpaper = {
        filename = lib.mkOption {
            type = lib.types.str;
            default = "";
            description = "Set wallpaper";
        };
    };
}