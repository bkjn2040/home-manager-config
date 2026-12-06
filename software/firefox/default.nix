{ config, lib, ... }:

let
  lockedBool = Value: {
    inherit Value;
    Status = "locked";
    Type = "boolean";
  };
in
{
  # Floccus reads this via its profile importer, not Firefox enterprise policy.
  # Credentials and the destination folder are set in each Firefox profile.
  xdg.configFile."floccus/linkwarden.json".text = builtins.toJSON [
    {
      type = "linkwarden";
      label = "Linkwarden (download only)";
      url = "http://thinkcentre:3000";
      serverFolder = "";
      localRoot = null;
      username = "";
      password = "";
      strategy = "slave";
      enabled = false;
      syncIntervalEnabled = true;
      syncInterval = 15;
      failsafe = true;
    }
  ];

  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = {
      Preferences =
        lib.genAttrs [
          "browser.formfill.enable"
          "browser.urlbar.autoFill"
          "browser.urlbar.clipboard.featureGate"
          "browser.urlbar.quickactions.enabled"
          "browser.urlbar.quicksuggest.enabled"
          "browser.urlbar.shortcuts.actions"
          "browser.urlbar.shortcuts.history"
          "browser.urlbar.shortcuts.tabs"
          "browser.urlbar.suggest.calculator"
          "browser.urlbar.suggest.clipboard"
          "browser.urlbar.suggest.engines"
          "browser.urlbar.suggest.history"
          "browser.urlbar.suggest.openpage"
          "browser.urlbar.suggest.quickactions"
          "browser.urlbar.suggest.recentsearches"
          "browser.urlbar.suggest.remotetab"
          "browser.urlbar.suggest.topsites"
          "browser.urlbar.suggest.trending"
          "browser.urlbar.suggest.weather"
          "browser.urlbar.unitConversion.enabled"
        ] (_: lockedBool false)
        // {
          "browser.urlbar.suggest.bookmark" = lockedBool true;
          "browser.startup.homepage" = {
            Value = "about:blank";
            Status = "default";
            Type = "string";
          };
          "browser.startup.page" = {
            Value = 0;
            Status = "default";
            Type = "number";
          };
          "browser.newtabpage.enabled" = {
            Value = false;
            Status = "default";
            Type = "boolean";
          };

          "browser.urlbar.maxHistoricalSearchSuggestions" = {
            Value = 0;
            Status = "locked";
            Type = "number";
          };
        };
      SearchSuggestEnabled = false;
      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        OnlineEnabled = false;
        Locked = true;
      };
      OverrideFirstRunPage = "";
      ExtensionSettings = {
        "adguardadblocker@adguard.com" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/adguardadblocker@adguard.com/latest.xpi";
          installation_mode = "force_installed";
          blocked_uninstall = true;
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/{446900e4-71c2-419f-a6a7-df9c091e268b}/latest.xpi";
          installation_mode = "force_installed";
          blocked_uninstall = true;
        };
        "{43e277d7-88f4-4d0f-b14d-3aa428e2da39}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/{43e277d7-88f4-4d0f-b14d-3aa428e2da39}/latest.xpi";
          installation_mode = "force_installed";
          blocked_uninstall = true;
        };
        "jordanlinkwarden@gmail.com" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/linkwarden/latest.xpi";
          installation_mode = "force_installed";
          blocked_uninstall = true;
        };
        "floccus@handmadeideas.org" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/floccus/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };
  };
}
