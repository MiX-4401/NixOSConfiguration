{ lib, config, ... }:

{
    options.MyCore.security.firewall = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Enable the firewall";
        };

        superharden = lib.mkOption {
            type = lib.types.bool;
            default = false;    # Prefer this to be disabled
            description = "Superharden firewall";
        };
        
        allowedTCPPorts = lib.mkOption {
            type = lib.types.listOf lib.types.int;
            default = [ ];
            description = "Allow a list of allowed TPC ports";
        };
        
        allowedUDPPorts = lib.mkOption {
            type = lib.types.listOf lib.types.int;
            default = [ ];
            description = "Allow a list of allowed UDP ports";
        };
    };

    config = lib.mkIf config.MyCore.security.firewall.enable {
        
        # Enable firewall via nftables
        networking.nftables.enable = true;      # Set nftables to the preferred firewall backend
        services.fail2ban.enable = true;        # Enable Fail2Ban, this typically uses iptables by default, however the networkin.nftables.enable option can change this to use nftables instead 
        networking.firewall = {
            enable = true;
            
            # Enable logging accessible via: journalctl -u firewall
            logRefusedPackets = true;    
            logRefusedConnections = true;

            # Allow specific incomming traffic
            allowedTCPPorts = config.MyCore.security.firewall.allowedTCPPorts ++ (if config.services.openssh.enable then config.services.openssh.ports else [ ]);   # Add SSH port by defaultif SSH is enabled
            allowedUDPPorts = config.MyCore.security.firewall.allowedUDPPorts ++ [ ];

            # Superharden
            allowPing = config.MyCore.security.firewall.superharden;
            checkReversePath = if config.MyCore.security.firewall.superharden then "scrict" else "loose";
        };
    };
}