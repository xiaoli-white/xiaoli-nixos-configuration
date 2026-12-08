{
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    elan
    (pkgs.buildFHSEnv {
      name = "pixi";
      targetPkgs =
        _: with pkgs; [
          pixi
        ];
      runScript = "pixi";
    })
  ];
  programs.uv = {
    enable = true;
    settings = {
      python-preference = "only-managed";
      pip.index-url = "https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple";
    };
    tool = {
      packages = [
      ];
      prune = true;
    };
  };
  xdg.configFile."pip/pip.conf".text = ''
    [global]
    index-url = https://pypi.tuna.tsinghua.edu.cn/simple
    extra-index-url = 
        https://mirrors.aliyun.com/pypi/simple/
    trusted-host = 
        pypi.tuna.tsinghua.edu.cn
        mirrors.aliyun.com
  '';
  programs.zsh.initContent = lib.mkAfter ''
    eval "$(devenv hook zsh)"
  '';
}
