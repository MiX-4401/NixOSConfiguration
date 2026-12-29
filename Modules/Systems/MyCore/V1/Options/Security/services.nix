{ lib, config, ... }:

let 
    baseline = {

        NoNewPrivileges = true;             # Prevent privlage escalation
        PrivateTmp = true;                  # Sandbox service with it's own temp
        ProtectSystem = "full";             # Prevent r/w to certain system dirs
        ProtectHome = "read-only";          # Prevent write to /home
        ProtectKernelTunables = true; 
        ProtectKernelModules = true;
        ProtectKernelLogs = true;
        ProtectClock = true;
        RestrictSUIDSGID = true;
        LockPersonality = true;
        UMask = "0022";                     # Set file umask
    };

    defaultServices = [
        # Network discovery
        "avahi-daemon"

        # Printing
        "cups"
        "cups-browsed"

        # Remote access
        "sshd"

        # Web servers
        "nginx"
        "httpd"

        # Databases
        "postgresql"
        "mysql"
        "redis"

        # Network applications
        "mosquitto"
        "unbound"

        # Monitoring
        "grafana"
        "prometheus"
        "prometheus-node-exporter"

        # Applications
        "vaultwarden"
        "navidrome"
        "miniflux"
    ];

    existingServices = lib.attrNames config.systemd.services;                                     # Grabs a list of services on the device
    applicableServices = lib.filter (name: lib.elem name defaultServices) defaultServices;        # Filters for services which are common between services on the device and the defaultServices list (this is to ensure that only the defaultServices which are actually installed on the devices are being impacted with the default baseline systemd hardening)
in {
    options.MyCore.security.services = {
        harden = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable custom systemd service hardening"; 
        };

        services = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "List of services to receive systemd hardening"; 
        }; 
    };

    config = lib.mkIf config.MyCore.security.services.harden = {
        systemd.services = lib.genAttrs ( config.MyCore.security.services.services ++ applicableServices ) (name: { serviceConfig = lib.mkMerge [ baseline ]; });
    };
}