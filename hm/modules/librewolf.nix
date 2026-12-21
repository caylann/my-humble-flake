{ pkgs, ... }:

{
  programs.librewolf = {
    enable = true;

    nativeMessagingHosts = [ pkgs.tridactyl-native ];

    settings = {
      "identity.fxaccounts.enabled" = true;
      "privacy.clearOnShutdown.cookies" = false;
      "privacy.clearOnShutdown.sessions" = false;
      "privacy.sanitize.sanitizeOnShutdown" = false;
      "toolkit.legacyUserProfileCustomizations.stylesheets" = false;
      "gfx.webrender.all" = true;
      "gfx.webrender.software" = false;
      "layers.acceleration.force-enabled" = true;
      "gfx.x11-egl.force-enabled" = true;
    };

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.zoom.full" = false;
      };

      userChrome = ''
        #TabsToolbar { display: none !important; }
        #sidebar-panel-header { display: none !important; }
        #sidebar-box { padding-inline-start: 0px !important; }

        * { border-radius: 0px !important; }

        :root,
        #main-window,
        panel,
        menupopup {
          --lwt-accent-color: #778899 !important;
          --toolbarbutton-icon-fill-attention: #778899 !important;
          --focus-outline-color: #778899 !important;
          --input-border-color: #778899 !important;
          --color-accent-primary: #778899 !important;
          --color-accent-primary-hover: #8fa3ab !important;
          --color-accent-primary-active: #5c6f76 !important;
          --button-primary-bgcolor: #778899 !important;
          --button-primary-hover-bgcolor: #8fa3ab !important;
          --button-primary-active-bgcolor: #5c6f76 !important;
        
          accent-color: #778899 !important;
        }
        
        ::selection {
          background-color: #778899 !important;
          color: #070909 !important;
        }

        #urlbar, .urlbar, #searchbar {
          --toolbar-field-border-color: #566370 !important;
          --toolbar-field-focus-border-color: #1f2429 !important;
          --toolbar-field-border-color-focus: #1f2429 !important;
        }

        #urlbar[focused="true"] > #urlbar-background,
        .urlbar[focused="true"] > .urlbar-background {
          border-color: #1f2429 !important;
          outline-color: #1f2429 !important;
        }
        
        #urlbar ::selection,
        .urlbar ::selection,
        #searchbar ::selection {
          background-color: #566370 !important;
          color: #f5f5f5 !important;
        }

        #star-button[starred] {
          fill: #778899 !important;
        }

      '';

      userContent = ''
        @-moz-document url-prefix("about:") {
          body {
            background-color: #0f1011 !important;
            color: #f5f5f5 !important;
          }
        
          * {
            border-radius: 0px !important;
          }
        
          button:hover, .button:hover {
            background-color: #778899!important;
            color: #0f1011 !important;
          }
        
          * {
            --text-color: #f5f5f5 !important;
            --color-accent-primary: light-dark(#77889955, #778899) !important;
            --color-accent-secondary: light-dark(#f5f5f555, #f5f5f5) !important;
          }
        
        }
      '';
    };
  };
}
