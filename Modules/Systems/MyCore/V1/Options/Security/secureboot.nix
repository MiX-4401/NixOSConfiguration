{ lib, config, pkgs, inputs, ... }:

# https://nix-community.github.io/lanzaboote/getting-started/enable-secure-boot.html

{
    options.MyCore.security.secureboot = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable secureboot";
        };

        measuredBoot = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable measured boott";
        };
    };

    config = lib.mkIf config.MyCore.security.secureboot.enable {

        # Install dependancies 
        environment.systemPackages = with pkgs; [
            sbctl       # SecureBootCtl utilities
        ];

        # Preapre Lanzaboote
        boot.loader.systemd-boot.enable = lib.mkForce false;    # Lanzaboote takes over systemd-boot
        
        # Enable Lanzaboote
        boot.lanzaboote = {
            enable = true;
            pkiBundle = "/var/lib/sbctl";           # sbctl automatically saves keys in the dir /var/lib/sbctl
            autoGenerateKeys.enable = true;         # Automatically generate keys via sbctl
            autoEnrollKeys.enable = true;           # Allow auto enrolling of keys
            autoEnrollKeys.autoReboot = true;       # Automatically reboot device to enroll keys
            configurationLimit = 4;                 # Required to limit the generations stored on the ESP
        };

        boot.lanzaboote.measuredBoot = lib.mkIf config.MyCore.security.secureboot.measuredBoot {
            enable = true;
            pcrs = [ 0 4 7 ];
        };
    };
}