{ lib, config, ... }:

{
    options.MyCore.security.networking = {
        harden = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable hardening of the network protocol";
        };

        rotateMacAddress = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable rotation of network devices mac addresses";
        };
    };

    config = lib.mkIf config.MyCore.security.networking.harden {

        # Disable unused network kernel modules
        boot.blacklistedKernelModules = [ 
            "dccp"   # Datagram Congestion Control Protocol
            "sctp"   # Stream Control Transmission Protocol
            "rds"    # Reliable Datagram Sockets
            "tipc"   # Transparent Inter-Process Communication
        ];


        # Harden systemd NetworkManager service
        systemd.services.NetworkManager = {
            serviceConfig = {
                NoNewPrivileges = true;
                ProtectSystem = "full";
                ProtectHome = true;
                RestrictSUIDSGID = true;
                PrivateTmp = true;
            };
        };

        # Harden NetworkManager
        networking.networkmanager = {
            
            # Disable dispatcherScripts
            dispatcherScripts = lib.mkForce [];

            
            # Randomise MAC address
            ethernet.macAddress = if config.MyCore.security.networking.rotateEthernetMacAddress then "random" else "preserve"; 
            wifi.macAddress = if config.MyCore.security.networking.rotateEthernetMacAddress then "random" else "preserve";

            # Logging
            logLevel = "TRACE";
        
            connectionConfig = {
                "ipv4.dhcp-send-hostname"     = false; # Disable hostname advertising ipv4
                "ipv4.dhcp-send-hostname-v2"  = 0;
                "ipv6.dhcp-send-hostname"     = false; # Disable hostname advertising ipv6
                "ipv6.dhcp-send-hostname-v2"  = 0;
            };
        };
    };
}