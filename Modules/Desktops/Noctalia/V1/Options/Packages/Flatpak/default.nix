{ lib, inputs, config, ... }:

{

    imports = [ inputs.flatpaks.homeModules.default ];
    options = {
        noctalia.packages.hmFlatpak.enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable Flatpak via Declarative-Flatpak";
        };

        noctalia.packages.hmFlatpak.packages = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [];
            description = "The list of packages to be installed";
        };

        noctalia.packages.hmFlatpak.remotes = lib.mkOption {
            type = lib.types.attrs;
            default = { "flathub" = "https://dl.flathub.org/repo/flathub.flatpakrepo"; };
            description = "The remote sources included";
        };
    };

    config = lib.mkIf config.noctalia.packages.hmFlatpak.enable {

        # Using DeclaritiveFlatpak syntax
        services.flatpak.packages = config.noctalia.packages.hmFlatpak.packages;
        services.flatpak.remotes = lib.mkMerge [ { "flathub" = "https://dl.flathub.org/repo/flathub.flatpakrepo"; } config.noctalia.packages.hmFlatpak.remotes ];
    };
}