{ lib, config, ... }:

{

    options.MyCore.security.hardenOpenSSH = {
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
            enable = config.MyCore.security.hardenOpenSSH.enable;
            ports = config.MyCore.security.hardenOpenSSH.ports;

            
            settings = lib.mkIf (config.MyCore.security.hardenOpenSSH.harden) {
                PasswordAuthentication = false;
                PermitRootLogin = "no";
            }; 
            extraConfig = lib.mkIf (config.MyCore.security.hardenOpenSSH.harden) ''
                AllowTcpForwarding yes
                X11Forwarding no
                AllowAgentForwarding no
                AllowStreamLocalForwarding no
                AuthenticationMethods publickey
            '';
        };
    };
}