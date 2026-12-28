{ lib, username, pkgs, config, ... }:

{
    imports = [
        # Bootstrap imports
        ../../../Modules/System/V1/bootstrap.nix     # Import of the systems environment configurations
        ../../../Modules/Noctalia/V1/bootstrap.nix   # Import of the desktop environment configurations
        ./CoreConfigs/system.nix
        ./CoreConfigs/desktop.nix
        
        # Host specific imports
        ./hardware-configuration.nix                # Imwport of hardware configurations and mount points 
        ./OtherConfigs/disko-config.nix             # Enable disko management of storage device partitions
        ./OtherConfigs/fingerprint.nix              # Enable fingerprint auth for PAM and sudo
        # ./OtherConfigs/lanzaboote.nix               # Enable secureboot via Lanzaboote implementation
    ];

    # Host specific software
    environment.systemPackages = with pkgs; [
        microcode-intel
        jellyfin-desktop
    ];
    
    boot.kernelPackages = pkgs.linuxPackages_zen;
}