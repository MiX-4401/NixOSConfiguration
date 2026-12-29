{ lib, config, ... }:

{
    options.noctalia.other.defaultApplications = {
        browser = lib.mkOption {
            type = lib.types.str;
            default = "zen.desktop";
            description = "Set the default browser";
        };
    };

    config = {
        xdg.mimeApps = {
            enable = true;
            defaultApplications = {
                "text/html" = config.noctalia.other.defaultApplications.browser;                    # HTML
                "x-scheme-handler/http" = config.noctalia.other.defaultApplications.browser;        # HTTP
                "x-scheme-handler/https" = config.noctalia.other.defaultApplications.browser;       # HTTPS
                "x-scheme-handler/about" = config.noctalia.other.defaultApplications.browser;       # ABOUT
                "x-scheme-handler/unknown" = config.noctalia.other.defaultApplications.browser;     # UNKNOWN
            };
        };
    };
}