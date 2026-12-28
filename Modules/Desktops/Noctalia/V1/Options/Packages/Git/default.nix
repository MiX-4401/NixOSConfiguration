{ lib, config, ... }:

{
    options = {
        noctalia.packages.git.enable = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Enable Git";
        };

        noctalia.packages.git.username = lib.mkOption {
            type = lib.types.str;
            default = "myusername";
            description = "Username to sign git";
        };

        noctalia.packages.git.email = lib.mkOption {
            type = lib.types.str;
            default = "myemail@gmail.com";
            description = "Email to sign git to";
        };
    };

    config = {
        programs.git = {
            enable = config.noctalia.packages.git.enable;
            settings = {
                user.name = config.noctalia.packages.git.username;
                user.email = config.noctalia.packages.git.email;
            };
        };
    };
}