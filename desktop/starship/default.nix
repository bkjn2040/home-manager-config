{ lib, ... }:

{
  programs.starship = {
    enable = true;
    presets = [ "catppuccin-powerline" ];
    settings = {
      palette = "catppuccin_mocha";
      add_newline = false;
      line_break.disabled = false;

      # Nix exports this while the development shell is active.
      env_var.nix_develop = {
        variable = "NIX_GCROOT";
        format = "[  Nix dev ]($style)";
        style = "bold fg:crust bg:green";
      };

      format = lib.concatStrings [
        "[](red)$username"
        "[](fg:red bg:peach)$directory"
        "[](fg:peach bg:yellow)$git_branch$git_status"
        "[](fg:yellow bg:green)$c$elixir$elm$golang$gradle$haskell$java$julia$nodejs$nim$rust$scala"
        "\${env_var.nix_develop}"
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

  programs.zsh.initContent = lib.mkOrder 1100 ''
    autoload -Uz add-zsh-hook

    starship_track_screen_clear() {
      case "$1" in
        clear|clear\ *|command\ clear|command\ clear\ *)
          starship_screen_cleared=1
          ;;
      esac
    }

    starship_space_between_prompts() {
      if (( starship_prompt_shown && ! starship_screen_cleared )); then
        print
      fi
      starship_prompt_shown=1
      unset starship_screen_cleared
    }

    add-zsh-hook preexec starship_track_screen_clear
    add-zsh-hook precmd starship_space_between_prompts
  '';
}
