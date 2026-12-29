{ lib, config, ... }:

{
    options.MyCore.security.root = {
        harden = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable the hardening of the root account";
        };
    };

    # Hardening root settings
    config = lib.mkIf config.MyCore.security.root.harden {
        
        # Disable root account by providing an unvalid hash
        users.users.root.hashedPassword = "!";
    };
}