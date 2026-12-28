{ config, pkgs, ... }:

{
    services.fprintd = {
        enable = true;
        enablePam = true;
    };
    security.pam.services.login.fprintAuth = true;
    security.pam.services.greetd.fprintAuth = true;
    security.pam.services.sudo.fprintAuth = true;
}