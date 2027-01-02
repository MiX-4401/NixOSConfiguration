{ lib, username, pkgs, config, ... }:

{
    imports = [
        # Bootstrap imports
        ../../../Modules/Systems/MyCore/V1/bootstrap.nix      # Import of the systems environment configurations
        ../../../Modules/Desktops/Noctalia/V1/bootstrap.nix   # Import of the desktop environment configurations
        ./CoreConfigs/system.nix
        ./CoreConfigs/desktop.nix
        
        # Host specific imports
        ./hardware-configuration.nix                # Imwport of hardware configurations and mount points 
        ./OtherConfigs/disko.nix                    # Enable disko management of storage device partitions
        ./OtherConfigs/fingerprint.nix              # Enable fingerprint auth for PAM and sudo
        ./OtherConfigs/networking.nix
    ];

    # Host specific software
    environment.systemPackages = with pkgs; [
        microcode-intel
        jellyfin-desktop
    ];

    boot.plymouth = {
        enable = true;
        theme = "bgrt";
    };

    boot.kernelParams = [ "quiet" "rd.udev.log_level=3" "rd.systemd.show_status=auto" ];
    boot.loader.timeout = 0;
    boot.consoleLogLevel = 3;
    
    boot.kernelPackages = pkgs.linuxPackages_zen;
}
