{
  config,
  pkgs,
  lib,
  ...
}:
{
  home.file.".p10k.zsh".source = ./p10k.zsh;

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;
    dotDir = config.home.homeDirectory;
    history = {
      size = 50000;
      ignoreAllDups = true;
      saveNoDups = true;
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "sudo"
        "extract"
      ];
    };

    shellAliases = {
      ll = "ls -l";
      npy3 = "nix shell nixpkgs#python3 --command python3";
    };
    plugins = [
      {
        name = "zsh-z";
        src = "${pkgs.zsh-z}/share/zsh-z";
        file = "zsh-z.plugin.zsh";
      }
      {
        name = "zsh-fast-syntax-highlighting";
        src = "${pkgs.zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting";
        file = "fast-syntax-highlighting.plugin.zsh";
      }
      {
        name = "zsh-history-substring-search";
        src = "${pkgs.zsh-history-substring-search}/share/zsh/plugins/zsh-history-substring-search";
        file = "zsh-history-substring-search.plugin.zsh";
      }
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
        file = "fzf-tab.plugin.zsh";
      }
      {
        name = "zsh-autopair";
        src = "${pkgs.zsh-autopair}/share/zsh/zsh-autopair";
        file = "autopair.zsh";
      }
    ];
    completionInit = "autoload -Uz compinit && compinit -u";
    initContent = lib.mkMerge [
      (lib.mkBefore ''
        fpath+=("${pkgs.zsh-completions}/share/zsh/site-functions")
        bindkey -e

        bindkey "^[[H" beginning-of-line
        bindkey "^[[F" end-of-line
        bindkey "^[[1~" beginning-of-line
        bindkey "^[[4~" end-of-line
        bindkey "\eOH" beginning-of-line
        bindkey "\eOF" end-of-line
      '')

      (lib.mkAfter ''
        ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)

        FAST_HIGHLIGHT_STYLES[path]='fg=blue'
        FAST_HIGHLIGHT_STYLES[path-to-dir]='fg=blue,underline'
        FAST_HIGHLIGHT_STYLES[pathseparator]='fg=blue'

        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
        [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

        if command -v devenv >/dev/null 2>&1; then
            eval "$(devenv hook zsh)"
        fi

        fpath=(~/.config/zsh/functions $fpath)
        autoload -Uz ~/.config/zsh/functions/*(:t)

        if [[ -d ~/.config/zsh/privacy ]]; then
            for file in $(find ~/.config/zsh/privacy -type f); do
                source "$file"
            done
        fi
      '')
    ];
  };
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };
  programs.nix-your-shell = {
    enable = true;
    enableZshIntegration = true;
  };

  xdg.configFile."zsh/functions/jttmp".text = "cd ~/Temp";
  xdg.configFile."zsh/functions/start-dec-tops-10".text = ''
    local curr=$PWD
    trap "cd $curr; trap - INT; kill -s INT $$" INT
    trap "cd $curr" EXIT

    cd ~/Simulators/dec-tops-10-simh-quickstart
    ./run.sh || true
  '';
  xdg.configFile."zsh/functions/start-comfyui".text = ''
    local curr=$PWD
    trap "cd $curr; trap - INT; kill -s INT $$" INT
    trap "cd $curr" EXIT

    cd ~/AI/ComfyUI/
    python3 main.py --enable-manager --enable-manager-legacy-ui "$@" || true
  '';
}
