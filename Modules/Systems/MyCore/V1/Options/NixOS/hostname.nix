{ username, lib, config, ... }:

{
    options.MyCore.nixos.hostname = lib.mkOption {
        type = lib.types.str;
        default = "${username}";
        description = "Set a device hostname";
    };

    config = {
        networking.hostName = config.MyCore.nixos.hostname;
    };
}