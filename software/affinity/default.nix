{ pkgs, ... }:

{
  # Affinity by Canva (v3), run under Wine via affinity-nix.
  # Use `affinity-v3 wine winecfg` etc. for prefix maintenance.
  home.packages = [
    pkgs.affinity-v3
  ];
}
