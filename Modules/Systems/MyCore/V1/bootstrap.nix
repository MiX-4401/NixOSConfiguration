{ inputs, pkgs, username, hostname, ... }: 

{

    # Import modular settings
    imports = [
        ./Options/NixOS/moduleBundle.nix
        ./Options/Nix/moduleBundle.nix
        ./Options/Security/moduleBundle.nix
        ./Options/Misc/moduleBundle.nix
    ];

    # NixOS
    nix.settings.experimental-features = [ "nix-command" "flakes" ];                    # Enable flake commands
    networking.hostName = hostname;                                                     # Set hostname
    system.stateVersion = "26.11";                                                      # Set NixOS version
    # nixpkgs.config.allowUnfree = true;
    environment.extraInit = "umask 0077";                                               # Set default permissions for new files/folders
    security.loginDefs.settings.UMASK = "077";
    
    # Boot
    boot.loader.systemd-boot.enable = true;                                             # Set bootloader as systemd
    boot.loader.efi.canTouchEfiVariables = true;                                        # Allow modyfing UEFI NVRAM to register the bootloader when NixOS is installed
    
    # Time/language/keyboard settings
    time.timeZone = "Australia/Melbourne";                                              # Set timezone to Australia, Melbourne
    i18n.defaultLocale = "en_AU.UTF-8";                                                 # Set local
    services.xserver.xkb.layout = "au";                                                 # Set keyboard layout
    services.xserver.xkb.variant = "";

    # Services
    services.upower.enable = true;                                                      # Enable upower power management
    services.power-profiles-daemon.enable = true;                                       # Enable power profiles for power extended management

    # Networking
    networking.networkmanager.enable = true;                                            # Enable NetworkManager as the default networkmanager
    hardware.bluetooth.enable = true;                                                   # Enable bluetoothe hardware

    # Users
    users.users.${username} = {                                                         # Create the defautl user with username passed from the nix flake
        isNormalUser = true;
        extraGroups = [ "wheel" "libvirtd" "networkmanager" ];
        shell = pkgs.zsh;
        initialPassword = username;
    };

    users.motd = ''
        ╔══════════════════════════════════════════════════════════════╗
        ║                 ⚠️  AUTHORIZED ACCESS ONLY  ⚠️               ║
        ╠══════════════════════════════════════════════════════════════╣
        ║                                                              ║
        ║  This system is restricted to authorised users only.         ║
        ║                                                              ║
        ║  Unauthorised  access, use, modification, or interference    ║
        ║  is strictly prohibited and may be monitored, logged, and    ║
        ║  reported to the appropriate authorities.                    ║
        ║                                                              ║
        ║  If you are not explicitly authorised to access this system, ║
        ║  disconnect immediately.                                     ║
        ║                                                              ║
        ║                 KEEP OUT. YOU HAVE BEEN WARNED.              ║
        ║                                                              ║
        ╚══════════════════════════════════════════════════════════════╝

    '';

    # System fonts                                                                                  # Install default fonts
    fonts.packages = with pkgs; [
        noto-fonts      # My favorite font pack <|:P
    ];

    # System packages
    environment.systemPackages = with pkgs; [                                                       # Install default software
        ncdu            # Filesystem size viewer (like WizTree)
        tree            # Filesystem utility (another one)
        brightnessctl   # Screen brightness controls 
        dosfstools      # DOS file system libraries
        ntfs3g          # DOS file system libraries
        btrfs-progs     # BTRFS file system libraries
        zip             # .zip tools
        unzip           # .zip unzip tools
        zstd            # .zstd tools
        gnutar          # .tar tools
        usbutils        # Usb utility tools           
        sbctl           # Secure boot utilities 
    ];  

    programs = {                                                                                    # Install default software
        zsh.enable = true;      # CLI shell
        git.enable = true;      # CLI project manager
        nano.enable = true;     # Simple TUI text editor
        yazi.enable = true;     # File browsing utility
    };
}