{
  pkgs,
  lib,
  config,
  ...
}:

{
  home.packages = [
    (pkgs.symlinkJoin {
      name = "guitarix-with-plugins";
      paths = [ pkgs.guitarix ];
      nativeBuildInputs = [ pkgs.makeWrapper ];

      postBuild = ''
        wrapProgram "$out/bin/guitarix" \
          --prefix LV2_PATH : "${
            lib.makeSearchPath "lib/lv2" [
              pkgs.guitarix
              pkgs.gxplugins-lv2
            ]
          }" \
          --prefix LV2_PATH : "${config.home.homeDirectory}/.lv2"
      '';
    })
  ];
}
