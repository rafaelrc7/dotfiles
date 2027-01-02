{
  config,
  lib,
  pkgs,
  osConfig,
  ...
}:

let
  common = import ../common/zsh.nix { inherit pkgs; };
  systemConfigured = osConfig != null && (osConfig.dotfiles.zsh.enable or false);
in
{
  home.packages = lib.optional (!systemConfigured) pkgs.nix-zsh-completions;

  programs.zsh = {
    enable = true;
    enableCompletion = false; # The shared initializer runs compinit.

    history = {
      size = lib.mkDefault common.historySize;
      path = lib.mkDefault "${config.xdg.stateHome}/zsh/history";
    };
    shellAliases = lib.mapAttrs (_: lib.mkDefault) common.aliases;

    # Home Manager adds its profile to fpath at order 520.
    initContent = lib.mkOrder 570 ''
      source ${common.interactiveInit}
    '';
  };
}
