{ config, ... }:

{
  programs.tmux = {
    enable = true;
    shell = "${config.programs.zsh.package}/bin/zsh";
  };
}
