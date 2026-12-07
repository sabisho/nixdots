{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.umbriel.nixosModules.default];

  programs.umbriel.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      # xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
  };
}
