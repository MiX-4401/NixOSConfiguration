{ config, pkgs, ... }:

# https://nix-community.github.io/lanzaboote/getting-started/enable-secure-boot.html

{

    imports = [
        lanzaboote.nixosModules.lanzaboote
    ];

    # Install dependancies 
    environment.systemPackages = with pkgs; [
        sbctl       # SecureBootCtl utilities
    ];

    # Preapre Lanzaboote
    boot.loader.systemd-boot.enable = lib.mkForce false;    # Lanzaboote takes over systemd-boot
    
    # Enable Lanzaboote
    boot.lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
    };
}