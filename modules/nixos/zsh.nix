{ config, lib, pkgs, ... }:

let
  common = import ../common/zsh.nix { inherit pkgs; };
in
{
  options.dotfiles.zsh.enable = lib.mkEnableOption "the common system-wide Zsh configuration" // {
    default = true;
  };

  config = lib.mkIf config.dotfiles.zsh.enable {
    users.defaultUserShell = pkgs.zsh;

    programs.zsh = {
      enable = true;
      histSize = common.historySize;
      histFile = "\${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history";

      enableCompletion = true;
      enableGlobalCompInit = false;
      shellAliases = common.aliases;

      interactiveShellInit = lib.mkAfter /* zsh */ ''
        ${common.historyInit}
        source ${common.interactiveInit}
      '';
    };
  };
}
