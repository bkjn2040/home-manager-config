# Firefox bookmark sync

Home Manager installs Floccus, configures the address bar to suggest bookmarks rather than history, tabs, or search-engine predictions, and writes a credential-free Floccus profile to `${XDG_CONFIG_HOME:-$HOME/.config}/floccus/linkwarden.json`. Pressing Enter still opens a typed URL or runs a normal web search; Firefox can show that default action in the dropdown.

## Once per Firefox profile

1. Run `home-manager switch --flake .#jun2040` and restart Firefox. Connect to Tailscale and confirm that `http://thinkcentre:3000` reaches Linkwarden. If the short name does not resolve, use the server's working Tailscale address in Floccus instead. Use the HTTP endpoint only over the trusted tailnet.
2. Create a new, empty Firefox bookmarks folder named **Linkwarden**. Keep existing bookmarks outside that folder: Floccus will overwrite local changes inside the synced folder.
3. Open Floccus → **Import/Export Profiles** → **Import profiles** and select `floccus/linkwarden.json` from your config directory. Do not reimport if the profile is already set up.
4. Edit the imported profile. Set **Bookmarks folder** to the empty Firefox folder and **Server folder** to the name/path of an existing Linkwarden collection. Floccus mirrors one collection and its subcollections per profile. Use separate profiles with separate local folders for independent top-level collections; a nonexistent collection path can create a new collection on the server.
5. Generate an access token in Linkwarden's settings and paste it into **Access token** in Floccus, not into the JSON or this repository. Grant Floccus network access if prompted. Check that the strategy is **Always undo local changes and download changes from other browsers**, enable the profile, and run **Sync now**. Add or edit synced bookmarks in Linkwarden, not inside the synced Firefox folder.

The import configures a 15-minute sync interval but leaves the profile disabled until the folder and token have been set. Home Manager does not overwrite live Floccus state on rebuild.
