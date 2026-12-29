config = lib.mkMerge [
        (lib.mkIf config.MyCore.security.firewall.enable {
            # Enable firewall via firewalld
            networking.firewall = {
                enable = true;
                nftables.enable = true;                                 # Set nftables to the preferred firewall backend
                
                # Enable logging accessible via: journalctl -u firewall
                logRefusedPackets = true;    
                logRefusedConnections = true;

                # Allow specific incomming traffic
                allowedTCPPorts = config.MyCore.security.firewall.allowedTCPPorts ++ (if config.services.openssh.enable then config.services.openssh.ports else [ ]);   # Add SSH port by defaultif SSH is enabled
                allowedUDPPorts = config.MyCore.security.firewall.allowedUDPPorts ++ [ ];
            };
        })

        (lib.mkIf config.MyCore.Security.firewall.superHarden {
            networking.firewall.allowPing = true;
            networking.firewall.checkReversePath = "scrict";
        })
    ];