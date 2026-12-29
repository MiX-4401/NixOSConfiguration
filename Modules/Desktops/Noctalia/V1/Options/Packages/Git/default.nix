{ lib, config, ... }:

{
    options.noctalia.packages.git = {
        enable = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Enable Git";
        };

        username = lib.mkOption {
            type = lib.types.str;
            default = "myusername";
            description = "Username to sign git";
        };

        email = lib.mkOption {
            type = lib.types.str;
            default = "myemail@gmail.com";
            description = "Email to sign git to";
        };
    };

    config = lib.mkIf config.noctalia.packages.git.enable {
        programs.git = {
            enable = true;
            settings = {
                user.name = config.noctalia.packages.git.username;
                user.email = config.noctalia.packages.git.email;
            };
        };
    };
}