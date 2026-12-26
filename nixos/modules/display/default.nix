{ pkgs, ... }:

# This module is just kind of going to manage both my display manager and xdg because I want to unify them and cannot think of a better place to put them tbh!!
{

  environment.systemPackages = with pkgs; [
    sddm-astronaut
    xdg-desktop-portal-gtk
    xdg-desktop-portal-gnome
  ];

  xdg = {
    portal = {
      enable = true;
      wlr = {
        enable = true;
        settings = {
          screencast = {
            chooser_type = "simple";
            chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
          };
        };
      };
      config = {
        common.default = [
          "gtk"
          "gnome"
        ];
      };
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-gnome
      ];
    };
  };
}
