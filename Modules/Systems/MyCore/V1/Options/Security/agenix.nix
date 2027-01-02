{ lib, config, ... }:

# https://ryantm.github.io/agenix/tutorial/#tutorial

{
    options.MyCore.security.agenix = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable secret managment via Agenix";
        };
        
        secrets = lib.mkOption {
            type = lib.types.listOf lib.types.attrs;
            default = [];
            description = "List of attributes for secrest following format of: [ { name = 'Wifi-USNC'; value.file = '../Secrets/Wifi-UNSC.age' } { ... } ]";
        };
    };

    # Hardening secret management
    config = lib.mkIf config.MyCore.security.agenix.enable {
        
        # Install Agenix CLI tools
        environment.systemPackages = [ inputs.agenix.packages."x86_64-linux".default ]; 

        # Remap my custom sercrets option to the expected 'age module' value
        age.secrets = lib.listToAttrs config.MyCore.security.agenix.secrets;
    };
}