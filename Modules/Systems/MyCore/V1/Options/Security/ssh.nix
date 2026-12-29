{ lib, config, ... }:

{

    options.MyCore.security.ssh = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable OpenSSH without hardening";
        };
        
        harden = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Enable the hardening of OpenSSH";
        };
        
        ports = lib.mkOption {
            type = lib.types.listOf lib.types.int;
            default = [ 9764 ];
            description = "Int of the TCP port for OpenSSH";
        };
    };

    # Hardening openssh settings
    config = {

        # SSH settings
        services.openssh = {
            enable = config.MyCore.security.ssh.enable;
            ports = config.MyCore.security.ssh.ports;

            # OpenSSH daemon hardening
            settings = lib.mkIf (config.MyCore.security.ssh.harden) {
                PasswordAuthentication = false;
                PermitRootLogin = "no";
            }; 

            # More OpenSSH daemon hardening
            extraConfig = lib.mkIf (config.MyCore.security.ssh.harden) ''
                AllowTcpForwarding yes
                X11Forwarding no
                AllowAgentForwarding no
                AllowStreamLocalForwarding no
                AuthenticationMethods publickey
            '';
        };
    };
}