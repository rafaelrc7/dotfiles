{ pkgs }:

rec {
  aliases = {
    diff = "diff --color=auto";
    dmesg = "dmesg --color=always";
    grep = "grep --color=auto";
    ip = "ip --color=auto";
    ls = "ls --color=auto";
    sudo = "sudo "; # Makes commands after sudo keep colour
  };

  historySize = 10000;

  historyInit = /* zsh */ ''
    if [[ -n $HISTFILE ]]; then
      [[ -d ''${HISTFILE:h} ]] || mkdir -p -- "''${HISTFILE:h}"
    fi
  '';

  completionInit = /* zsh */ ''
    # Initialize completion before plugins that wrap ZLE widgets.
    typeset -U fpath
    for zsh_profile in "/etc/profiles/per-user/$USER" "$HOME/.nix-profile"; do
      for zsh_dir in "$zsh_profile/share/zsh/site-functions" \
        "$zsh_profile/share/zsh/$ZSH_VERSION/functions" \
        "$zsh_profile/share/zsh/vendor-completions"; do
        [[ -d $zsh_dir ]] && fpath+=("$zsh_dir")
      done
    done
    unset zsh_profile zsh_dir

    autoload -Uz compinit
    zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
    zstyle ':completion:*' menu select
    setopt COMPLETE_ALIASES
    zmodload zsh/complist
    zsh_cache_dir="''${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
    if [[ -d $zsh_cache_dir ]] || mkdir -p -- "$zsh_cache_dir"; then
      compinit -d "$zsh_cache_dir/.zcompdump-$ZSH_VERSION"
    else
      compinit -D
    fi
    unset zsh_cache_dir
    _comp_options+=(globdots)
  '';

  pluginInit = /* zsh */ ''
    # Initialize vi mode before custom widgets and keybindings.
    bindkey -v
    ZVM_INIT_MODE=sourcing
    ZVM_LAZY_KEYBINDINGS=false
    ZVM_AUTO_COMPILE=false
    source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh

    # History search widgets.
    autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
    zle -N up-line-or-beginning-search
    zle -N down-line-or-beginning-search

    for keymap in viins vicmd; do
      bindkey -M "$keymap" "^[[A" up-line-or-beginning-search
      bindkey -M "$keymap" "^[OA" up-line-or-beginning-search
      bindkey -M "$keymap" "^[[B" down-line-or-beginning-search
      bindkey -M "$keymap" "^[OB" down-line-or-beginning-search
      bindkey -M "$keymap" "^[[H" beginning-of-line
      bindkey -M "$keymap" "^[[F" end-of-line
      bindkey -M "$keymap" "^[[3~" delete-char
    done
    unset keymap

    bindkey -M vicmd "k" up-line-or-beginning-search
    bindkey -M vicmd "j" down-line-or-beginning-search

    # Vi navigation in the completion menu.
    bindkey -M menuselect 'h' vi-backward-char
    bindkey -M menuselect 'l' vi-forward-char
    bindkey -M menuselect 'j' vi-down-line-or-history
    bindkey -M menuselect 'k' vi-up-line-or-history

    source ${pkgs.zsh-nix-shell}/share/zsh-nix-shell/nix-shell.plugin.zsh
  '';

  functions = /* zsh */ ''
    # Common interactive utility functions.
    extract() {
      if [ -z "$1" ]; then
        echo "Usage: extract <path/file_name>.<zip|rar|bz2|gz|tar|tbz2|tgz|Z|7z|xz|ex|tar.bz2|tar.gz|tar.xz>"
      else
        if [ -f "$1" ]; then
          case "$1" in
            *.tar.bz2)   tar xvjf "$1"    ;;
            *.tar.gz)    tar xvzf "$1"    ;;
            *.tar.xz)    tar xvJf "$1"    ;;
            *.lzma)      unlzma "$1"      ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x -ad "$1" ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xvf "$1"     ;;
            *.tbz2)      tar xvjf "$1"    ;;
            *.tgz)       tar xvzf "$1"    ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *.xz)        unxz "$1"        ;;
            *.exe)       cabextract "$1"  ;;
            *)           echo "extract: '$1' - unknown archive method" ;;
          esac
        else
          echo "$1 - file does not exist"
        fi
      fi
    }
  '';

  prompt = /* zsh */ ''
    autoload -Uz add-zsh-hook vcs_info
    zstyle ':vcs_info:*:dotfiles-prompt:*' enable git
    zstyle ':vcs_info:*:dotfiles-prompt:*' max-exports 3
    zstyle ':vcs_info:git:dotfiles-prompt:*' check-for-changes true
    zstyle ':vcs_info:git:dotfiles-prompt:*' stagedstr ' +'
    zstyle ':vcs_info:git:dotfiles-prompt:*' unstagedstr ' *'
    zstyle ':vcs_info:git:dotfiles-prompt:*' formats '%b' '%c' '%u'
    zstyle ':vcs_info:git:dotfiles-prompt:*' actionformats '%b|%a' '%c' '%u'

    myprompt() {
      local prefix=""
      [[ -n ''${SSH_CONNECTION:-} ]] && prefix+="%F{yellow}(ssh)%f "
      [[ -v IN_NIX_SHELL ]] && prefix+="%F{blue}(nix-sh) "

      vcs_info_msg_0_=""
      vcs_info_msg_1_=""
      vcs_info_msg_2_=""
      vcs_info dotfiles-prompt
      psvar[1]=$vcs_info_msg_0_
      psvar[2]=$vcs_info_msg_1_
      psvar[3]=$vcs_info_msg_2_

      PS1="%B''${prefix}%(!.%F{red}root.%F{cyan}%n)%F{blue}@%F{cyan}%m%F{blue}:%F{cyan}%3~ %(!.%F{red}#.%F{green}$)%b%f "
      RPROMPT="%1(V.%B%F{magenta}[%1v%F{green}%2v%F{red}%3v%F{magenta}]%b%f.)%(?..%1(V. .)%B%F{red}<FAIL>%b %?)%f"
    }

    add-zsh-hook precmd myprompt
  '';

  interactiveInit = pkgs.writeText "dotfiles-zsh-init.zsh" /* zsh */ ''
    # Both /etc/zshrc and Home Manager's .zshrc can source this file.
    [[ ''${_dotfiles_zsh_initialized:-0} == 1 ]] && return 0

    ${completionInit}
    ${pluginInit}
    ${functions}

    ZSH_AUTOSUGGEST_STRATEGY=(completion)
    source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh

    source ${pkgs.vte.override {
      withApp = false;
      gtkVersion = null;
    }}/etc/profile.d/vte.sh
    ${prompt}

    source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    typeset -g _dotfiles_zsh_initialized=1
  '';
}
