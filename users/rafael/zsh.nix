{
  lib,
  config,
  ...
}:
{
  imports = [ ../../modules/home/zsh.nix ];

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  programs.tmux.shell = lib.getExe config.programs.zsh.package;
  programs.tmux.extraConfig = ''
    set -g default-command ${lib.getExe config.programs.zsh.package}
  '';

  programs.zsh = {
    dotDir = "${config.xdg.configHome}/zsh";

    history = {
      expireDuplicatesFirst = true;
      ignorePatterns = [
        "rm *"
        "pkill *"
      ];
    };

    shellAliases = {
      nixdev = "nix develop -c zsh";
    };

    siteFunctions = {
      foot_title = /* zsh */ ''
        printf '\033]0;%s\007' "$1"
      '';

      foot_restore_title = /* zsh */ ''
        printf '\033]0;%s\007' "$TERM"
      '';
    };

    initContent = /* zsh */ ''
      if [[ $TERM == foot* ]]; then
        autoload -Uz add-zsh-hook foot_title foot_restore_title
        add-zsh-hook preexec foot_title
        add-zsh-hook precmd foot_restore_title
      fi
    '';

    loginExtra = /* zsh */ ''
      # Autostart Hyprland
      if command -v uwsm > /dev/null && uwsm check may-start > /dev/null; then
          exec uwsm start hyprland-uwsm.desktop
      fi
    '';
  };
}
