{ pkgs, lib, config, ... }:

{
    options.MyCore.nix.updates = {
        downloadBufferSize = lib.mkOption {
            type = lib.types.int;
            default = 67108864; # 64 MiB
            description = "Set the download buffer size for Nix in bytes";
        };
    };

    config = {
        nix.settings.download-buffer-size = config.MyCore.nix.updates.downloadBufferSize;
    };
}