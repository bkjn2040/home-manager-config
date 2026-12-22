{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "jun2040";
  home.homeDirectory = "/home/jun2040";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # (pkgs.python311.withPackages (ppkgs: [
    #   ppkgs.tqdm
    #   ppkgs.bqplot
    #   ppkgs.numpy
    #   ppkgs.scipy
    #   ppkgs.matplotlib
    #   ppkgs.jupyterlab
    # ]))
    pkgs.scala
    pkgs.sbt
    pkgs.gcc
    pkgs.cmake

    pkgs.pwvucontrol
    pkgs.mpv
    # SMPlayer 26.8.29's bundled web server promotes a harmless GCC 16 warning
    # to an error. Remove the blanket -Werror until upstream fixes the source.
    (pkgs.smplayer.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace webserver/Makefile \
          --replace-fail " -Werror " " "
      '';
    }))

    pkgs.grim
    pkgs.slurp
    pkgs.wl-clipboard

    pkgs.feh

    pkgs.zip

    pkgs.nettools

    pkgs.deskreen

    pkgs.shotcut

    # PDF viewer used by VimTeX for forward/inverse SyncTeX search.
    pkgs.zathura

    pkgs.codex
    pkgs.claude-code
  ];

  imports = [
    ./desktop/hyprland
    ./desktop/wayle
    ./desktop/walker
    ./desktop/starship
    ./desktop/tmux

    ./software/discord
    ./software/spotify
    ./software/kitty
    ./software/kdeconnect
    ./software/neovim
    ./software/firefox
    ./software/git
    ./software/ssh
    ./software/unzip
    ./software/guitarix.nix
  ];

  # Home Manager is pretty goo at managing otfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';

  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/jun2040/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.bash.sessionVariables = {
    TERM = "xterm-color256";
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      nix() {
        if [[ $1 == develop && -t 0 ]]; then
          local arg
          for arg in "$@"; do
            case "$arg" in
              -c|--command|--phase|--unpack|--configure|--build|--check|--install|--installcheck|--help|--version|--)
                command nix "$@"
                return
                ;;
            esac
          done

          # Nix runs the build setup and shellHook before executing this command.
          set -- "$@" --command ${pkgs.coreutils}/bin/env \
            SHELL=${config.programs.zsh.package}/bin/zsh ${config.programs.zsh.package}/bin/zsh -i
        fi

        command nix "$@"
      }
    '';
  };

  # A project's .envrc can use `use flake` to enter its pinned toolchain.
  # Run `direnv allow` once in each trusted project.
  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
