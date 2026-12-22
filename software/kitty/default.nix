{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    settings.shell = "${config.programs.zsh.package}/bin/zsh";
    font = {
      name = "JetBrainsMono Nerd Font";
      package = pkgs.nerd-fonts.jetbrains-mono;
    };
  };
}
