# disko-config.nix

# Paritioning scheme
# Disk
#   Boot
#   Root
#       LUKs
#           BTRFS - Root    /root
#           BTRFS - Swap    /.swapvol
#           BTRFS - Nix     /nix
#           BTRFS - Home    /home

{
    # Physical disk one configs
    disko.devices.disk.my-disk = {
        type = "disk";
        device = "/dev/disk/by-id/nvme-SAMSUNG_MZVL2512HCJQ-00BH1_S63ZNE0R300787";
        content = {
            type = "gpt";
        
            # UEFI System Partition (Boot partition) 
            partitions.USP.size = "500M";
            partitions.USP.type = "EF00";
            partitions.USP.content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
            };

            # Root partition (w/ LUKs encryption)
            partitions.ROOT.size = "100%";
            partitions.ROOT.content = {
                type = "luks";
                name = "crypted";
                # settings.allowDiscards = true;  # Help manage SSD blocks and extend SSD life
                # settings.keyFile = "";  # What does this do?
                
                # Subvolumes
                content = {
                    type = "btrfs";
                    extraArgs = [ "-f" ];

                    subvolumes."/root" = {
                        mountpoint = "/";
                        mountOptions = [ "compress=zstd" "noatime" "ssd" "datasum" "datacow" ];
                    };
                    subvolumes."/swap" = {
                        mountpoint = "/.swapvol";
                        swap.swapfile.size = "19G";  # 120% of the total RAM in the device (16GB)
                    };
                    subvolumes."/nix" = {
                        mountpoint = "/nix";
                        mountOptions = [ "compress=zstd" "noatime" "ssd" "datasum" "datacow" ];
                    };
                    subvolumes."/home" = {
                        mountpoint = "/home";
                        mountOptions = [ "compress=zstd" "noatime" "ssd" "datasum" "datacow" ];
                    };
                };
            };
        };
    };
}