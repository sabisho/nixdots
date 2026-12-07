{
  imports = [
    ./config.nix
  ];

  services = {
    cliphist.enable = true;
  };

  programs.noctalia = {
    enable = true;
  };

  xdg.configFile."noctalia/templates/yomu-theme.toml.template" = {
    source = ./templates/yomu-theme.toml.template;
  };

  xdg.configFile."noctalia/templates/papirus-colors.template" = {
    source = ./templates/papirus-colors.template;
  };

  xdg.configFile."noctalia/templates/papirus-recolor.sh" = {
    source = ./templates/papirus-recolor.sh;
    executable = true;
  };
}
