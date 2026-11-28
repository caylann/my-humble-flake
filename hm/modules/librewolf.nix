{
  programs.librewolf = {
    enable = true;

    settings = {
      "identity.fxaccounts.enabled" = true;
      "privacy.clearOnShutdown.cookies" = false;
      "privacy.clearOnShutdown.sessions" = false;
      "privacy.sanitize.sanitizeOnShutdown" = false;
    };

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        "browser.zoom.full" = false;

        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
      };

      userChrome = ''
        #TabsToolbar { display: none !important; }
        #sidebar-panel-header { display: none !important; }
        #sidebar-box { padding-inline-start: 0px !important; }

        * { border-radius: 0px !important; }
      '';
    };
  };
}
