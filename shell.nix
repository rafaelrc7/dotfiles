{
  pkgs ? import <nixpkgs> { },
  ...
}:
pkgs.mkShell {
  shellHook = ''
    export NH_FLAKE=$(git rev-parse --show-toplevel);

    ln -sfn "''${XDG_CONFIG_HOME:-$HOME/.config}/hypr/.luarc.json" \
      "$NH_FLAKE/users/rafael/hyprland/lua/.luarc.json"
  '';
  nativeBuildInputs = with pkgs; [
    nh
  ];
}
