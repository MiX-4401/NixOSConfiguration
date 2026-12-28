{ config, ... }:

{
    # MyCore.security options
    config.MyCore.security.hardenSudo.enable = false;
    config.MyCore.security.hardenOpenSSH.enable = true;
    config.MyCore.security.hardenOpenSSH.harden = false;
    config.MyCore.security.hardenRoot.enable = false;
    config.MyCore.security.hardenFirewall.enable = false;
    # config.MyCore.security.hardenServices.enable = false;
    # config.MyCore.security.hardenServices.services = [ "sshd" "cups" ]; #"nscd" 
    config.MyCore.security.hardenPam.enable = false;
    config.MyCore.security.hardenNetwork.enable = false;
    config.MyCore.security.hardenUSB.enable = false;
    config.MyCore.security.hardenUSB.rules = '''';
    
    # MyCore.nix options
    config.MyCore.nix.allowUnfreeSoftware = true;
    
    # MyCore.misc options
    config.MyCore.misc.wallpaper.filename = "rainworld12.png";
    config.MyCore.misc.gaming.enable = false;

    # MyCore.nixos options
    config.MyCore.nixos.garbageCollection.enable = true;
    config.MyCore.nixos.garbageCollection.period = "daily";
    config.MyCore.nixos.osVersion = "26.11";
    config.MyCore.nixos.hostname = "ejlaptop";
}

