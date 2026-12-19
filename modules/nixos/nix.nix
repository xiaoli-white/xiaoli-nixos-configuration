{ inputs, pkgs, ... }:
{
  nixpkgs = {
    overlays = [
      inputs.self.overlays.additions
      inputs.self.overlays.modifications
    ];
  };

  nix = {
    settings = {
      auto-optimise-store = true;
      keep-derivations = true;
      keep-outputs = false;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        "xiaoli"
      ];
      flake-registry = "";
      substituters = [
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://cache.nixos.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      ];
      extra-substituters = [
        "https://nixpkgs-wayland.cachix.org"
        "https://deepseek-harness-nix.cachix.org"
        "https://noctalia.cachix.org"
        "https://nix-cache.duxlabs.dev"
      ];
      extra-trusted-public-keys = [
        "nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
        "deepseek-harness-nix.cachix.org-1:5NrkwLN9veNMhiINtU5ZeV4isXFhFsOwn6Ms7J1M+TA="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
      ];
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
    silent = true;
    settings = {
      global = {
        warn_timeout = "1200s";
      };
    };
  };

  environment.systemPackages = with pkgs; [
    nvd
    inputs.nix-sweep.packages.${pkgs.system}.default
  ];
}
