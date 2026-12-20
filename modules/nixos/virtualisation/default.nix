{ ... }:
{
  imports = [
    ./docker.nix
    ./k8s.nix
    ./libvirt.nix
    ./podman.nix
    ./virtualbox.nix
    ./vm-isolation.nix
    ./vm-isolation-scripts.nix
  ];
}
