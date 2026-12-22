{ lib, ... }:

{
  programs.starship = {
    enable = true;
    presets = [ "catppuccin-powerline" ];
    settings = {
      palette = "catppuccin_mocha";
      add_newline = false;
      line_break.disabled = false;

      format = lib.concatStrings [
        "[](red)$username"
        "[](fg:red bg:peach)$directory"
        "[](fg:peach bg:yellow)$git_branch$git_status"
        "[](fg:yellow bg:green)$c$elixir$elm$golang$gradle$haskell$java$julia$nodejs$nim$rust$scala"
        "[](fg:green bg:sapphire)$docker_context"
        "[](fg:sapphire bg:lavender)$time[](fg:lavender)"
        "$line_break$character"
      ];
    }
    //
      lib.genAttrs
        [
          "elixir"
          "elm"
          "gradle"
          "julia"
          "nim"
          "scala"
        ]
        (_: {
          style = "fg:crust bg:green";
          format = "[ $symbol($version )]($style)";
        });
  };
}
