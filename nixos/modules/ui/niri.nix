{ inputs, pkgs, ... }:

{
  programs.niri.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
  };
  environment.systemPackages = with pkgs; [
    alacritty
    fuzzel
    libwacom
    mako
    noctalia-shell
    noctalia-greeter
    niri
    xwayland-satellite
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

}
