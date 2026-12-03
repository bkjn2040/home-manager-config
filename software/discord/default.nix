{ pkgs, ... }:

{
  # programs.discord = {
  #   enable = true;
  #   settings = {
  #     SKIP_HOST_UPDATE = true;
  #   };
  # };

  home.packages = [
    (pkgs.discord.override {
      unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.jq ];
        postInstall = (old.postInstall or "") + ''
          app="$out/opt/Discord"
          jq --arg root "$app/modules" \
            '. + {disableUpdater: true, localModulesRoot: $root}' \
            "$app/resources/build_info.json" > build_info.patched.json
          install -m 444 build_info.patched.json "$app/resources/build_info.json"
        '';
      });
    })
  ];
}
