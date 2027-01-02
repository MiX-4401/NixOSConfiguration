{
    description = "Multi-Host Modular System Configurations for 26.11";
    
    inputs = {

        ###################
        # System software #
        ###################

        # NixOS nixpkgs contains: Software packages, helper libraries
        nixpkgs.url         = "github:NixOS/nixpkgs/nixos-26.11";
        nixpkgsUnstable.url = "github:NixOS/nixpkgs/nixos-unstable";

        # Noctalia contains: Premade desktop environment
        noctalia.url = "github:noctalia-dev/noctalia";
        noctalia.inputs.nixpkgs.follows = "nixpkgs";

        noctalia-plugins.url = "github:noctalia-dev/official-plugins";
        noctalia-plugins.flake = false;
    
        # Diskio contains: Helper libraries for declarative disk management
        disko.url = "github:nix-community/disko";
        disko.inputs.nixpkgs.follows = "nixpkgs";

        # Home manager contains: Software helper libraries for ~/.config and ~/ management
        homeManager.url = "github:nix-community/home-manager/release-26.11";
        homeManager.inputs.nixpkgs.follows = "nixpkgs";

        # Lanzaboote contains: Helper libraries for enabling secureboot systems
        lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
        lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

        # Agenix contains: Helper libraries for enabling secret key management
        agenix.url = "github:ryantm/agenix";
        agenix.inputs.nixpkgs.follows = "nixpkgs";

        # NixFlatpak contains: Software helper for declaritive Flatpak management (used for Bottles)
        # flatpaks.url = "github:in-a-dil-emma/declarative-flatpak/latest";

        #######################
        # Additional software #
        #######################

        # Browser Zen
        zen-browser.url = "github:youwen5/zen-browser-flake";
        zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = inputs@{ self, nixpkgs, nixpkgsUnstable, homeManager, disko, lanzaboote, agenix, noctalia, ... }:
    let
        # Set default packages
        system = "x86_64-linux";
        pkgs            = import nixpkgs            { inherit system; config.allowUnfree = true; };     # Incorporate stable Nix packages
        pkgsUnstable    = import nixpkgsUnstable    { inherit system; config.allowUnfree = true; };     # Incorporate unstable Nix packages
    in { 
        
        ######################
        # Development Shells #
        ######################

        devShells.${system} = {
            forensics       = import ./Modules/Shells/Forensics/default.nix         { inherit pkgs; };    # nix develop .#forensics         Forensics development shell
            troubleshooting = import ./Modules/Shells/Troubleshooting/default.nix   { inherit pkgs; };    # nix develop .#troubleshooting   Troubleshooting shell
        };

        ##########
        # Hosts  #
        ##########
        
        # My desktop configuration
        nixosConfigurations.ejdesktop = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = { inherit inputs pkgs pkgsUnstable; username = "ejradford"; hostname = "ejdesktop"; };
            modules = [ ./Hosts/ejdesktop/V1/configuration.nix disko.nixosModules.disko ];  # System impacting modules are imported here. Other modules are imported lazely elsewhere
        };

        # My laptop configuration
        nixosConfigurations.ejlaptop = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = { inherit inputs pkgs pkgsUnstable; username = "ejradford"; hostname = "ejlaptop"; };
            modules = [ ./Hosts/ejlaptop/V1/configuration.nix disko.nixosModules.disko lanzaboote.nixosModules.lanzaboote inputs.agenix.nixosModules.agenix ];
        };

    };
}