{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wechat
    qq
  ];
}
