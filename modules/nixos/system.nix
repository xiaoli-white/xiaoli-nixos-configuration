{ pkgs, ... }:
{
  system.stateVersion = "26.05";

  environment.sessionVariables = {
    SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
    SSL_CERT_DIR = "/etc/ssl/certs";
    REQUESTS_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt";
    CURL_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt";
  };
  security.pki.installCACerts = true;
  security.polkit.enablePkexecWrapper = true;

  environment.systemPackages = with pkgs; [
    bubblewrap
    file
    kmod
    psmisc
  ];
}
