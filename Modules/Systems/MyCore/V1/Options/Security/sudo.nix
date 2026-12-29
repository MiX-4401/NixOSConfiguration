{ lib, config, ... }:

{
    options.MyCore.security.sudo = {
        harden = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Enable the hardening of sudo"; 
        };
    };

    # Hardening sudo settings
    config = lib.mkIf config.MyCore.security.sudo.harden {
        security.sudo = {
            execWheelOnly = true;   # Allow only users from the 'Wheel' group access to sudo
        };
    };
}