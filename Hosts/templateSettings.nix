# MyCore settings

config.MyCore.security.sudo.harden = false;
config.MyCore.security.ssh.enable = true
config.MyCore.security.ssh.harden = false;
config.MyCore.security.root.harden = false;
config.MyCore.security.firewall.enable = false;
config.MyCore.security.firewall.superharden = false;
config.MyCore.security.allowedTCPPorts = [];
config.MyCore.security.allowedUDPPorts = [];
config.MyCore.security.services.harden = false;
config.MyCore.security.services.services = [];
config.MyCore.security.networking.harden = false;
config.MyCore.security.rotateMacAddress = false;
config.MyCore.security.pam.harden = false;
config.MyCore.security.ports.harden = false;
config.MyCore.security.ports.rules = "";
config.MyCore.security.secureboot.enable = false;
config.MyCore.security.agenix.enable = true;
# config.MyCore.nix.updates.downloadBufferSize = 
config.MyCore.nix.garbageCollection.enable = false; 
config.MyCore.nix.garbageCollection.period = "weekly";
config.MyCore.nixos.printing.enable = false;
config.MyCore.nixos.printing.allowAutoDiscovery = false;
# config.MyCore.nixos.printing.drivers = [];
# config.MyCore.nixos.printing.printers = [];
config.MyCore.misc.gaming.enable = false;
config.MyCore.misc.gaming.enableModrinth = false;
config.MyCore.misc.wallpaper = "";
config.MyCore.misc.virtualisation.enable = false;
config.MyCore.misc.virtualisation.enableGPUPassthroughSupport = false;

# Noctalia settings

# config.noctalia.other.defaultApplications.browser = ""
config.noctalia.bundles.extra.enable = false;
config.noctalia.bundles.gaming.enable = false;
config.noctalia.bundles.gaming.games = false;
config.noctalia.bundles.office.enable = false;
config.noctalia.bundles.social.enable = false;
config.noctalia.bundles.desktop.enable = false;
config.noctalia.bundles.troubleshooting.enable = false;
# config.noctalia.packages.hyprland.sensitivity = 
# config.noctalia.packages.hyprland.scrollFactor = 
# config.noctalia.packages.hyprland.monitors = []
# config.noctalia.packages.hyprland.layout = "
config.noctalia.packages.git.enable = true;
# config.noctalia.packages.git.username = ""
config.noctalia.packages.git.email = "";