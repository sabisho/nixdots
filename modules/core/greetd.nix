{username, ...}: {
  services.displayManager.noctalia-greeter = {
    enable = true;
    # Allow Noctalia's auto_sync to update wallpaper, palette, font, and layout without a Polkit prompt
    passwordlessSyncUsers = [username];

    settings = {
      user.default = username;

      appearance = {
        scheme = "Synced";
        password_style = "random";
        corner_radius_scale = 2.0;
        font_family = "Adwaita Sans";
        wallpaper = {
          fill_mode = "crop";
          blur = 0.5;
          tint = 0.25;
        };
      };

      clock = {
        enabled = true;
        position = "above-panel";
        time_format = "{:%H:%M}";
        date_format = "%A, %x";
        time_font_size = 64;
        date_font_size = 16;
      };

      cursor = {
        theme = "Adwaita";
        size = 24;
      };

      keyboard = {
        layout = "us";
      };

      output = {
        scale = 1.0;
      };
    };
  };

  # polkit is required for the Noctalia v5 → greeter sync to work
  security.polkit.enable = true;
}
