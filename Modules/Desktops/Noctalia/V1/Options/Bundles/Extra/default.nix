{ lib, config, pkgs, ... }:

{
    options.noctalia.bundles.extra = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable the package bundle containing software relating to misc extra software for fun";
        };
    };

    config = lib.mkIf config.noctalia.bundles.extra.enable {
        home.packages = with pkgs; [
            fastfetch   # Alternative to neofetch
            cbonsai     # Cool asci bonsai trees
            cmatrix     # Cool asci Matrix screensaver
            cava        # Cool asci audio visualiser
        ];
    };
}