{ pkgs, ... }:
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
}
