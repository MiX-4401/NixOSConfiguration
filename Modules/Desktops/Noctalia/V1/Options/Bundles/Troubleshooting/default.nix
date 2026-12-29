{ lib, config, pkgs, ... }:

{
    options.noctalia.bundles.troubleshooting = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Set the package bundle containing software relating to troubleshooting";
        };
    };

    config = lib.mkIf config.noctalia.bundles.troubleshooting.enable {
        home.packages = with pkgs; [
            nvme-cli        # nvme-cli
            smartmontools   # smartcl
            yubikey-manager # ykman
            pam_u2f         # pamu2fcfg
        ];
    };
}