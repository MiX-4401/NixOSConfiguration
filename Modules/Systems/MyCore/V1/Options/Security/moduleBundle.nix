{ ... }:

{
    imports = [
        ./firewall.nix
        ./ssh.nix
        ./root.nix
        ./sudo.nix
        ./networking.nix
        ./services.nix
        ./pam.nix
        ./ports.nix
        ./secureboot.nix
        ./agenix.nix
        # ./auditing.nix    To be re-built
        # ./sandboxing.nix  To be re-built
    ];
}