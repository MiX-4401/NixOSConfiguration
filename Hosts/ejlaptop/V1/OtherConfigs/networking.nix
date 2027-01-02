{ config, ... }:

{
    # Assign NetworkManager profiles
    networking.networkmanager.ensureProfiles.profiles = {
        # UNSC
        Wifi-UNSC = {
            connection.id = "Wifi-UNSC";
            connection.autoconnect = true;
            connection.type = "wifi";

            ipv4.method = "auto";
            ipv6.method = "auto";

            wifi.mode = "infrastructure";
            wifi.ssid = "UNSC";

            wifi-security.key-mgmt = "wpa-psk";
            wifi-security.psk-flags = 0;
        };
    };

    # Assign password file keys
    networking.networkmanager.ensureProfiles.secrets.entries = [
        # UNSC
        {
            matchID = "Wifi-UNSC";
            matchType = "wifi";
            matchSetting = "wifi-security";
            key = "psk";
            file = config.age.secrets.Wifi-UNSC.path;
        }
    ];
}