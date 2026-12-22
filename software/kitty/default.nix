{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    themeFile = "Catppuccin-Mocha";
    settings = {
      background_opacity = "0.85";
      shell = "${config.programs.zsh.package}/bin/zsh";
      window_padding_width = "8 4";
      placement_strategy = "top";
      font_size = "12";
    };
    font = {
      name = "JetBrainsMono Nerd Font";
      package = pkgs.nerd-fonts.jetbrains-mono;
    };
  };
}
