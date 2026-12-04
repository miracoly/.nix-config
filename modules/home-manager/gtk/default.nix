{
  config,
  pkgs,
  ...
}: {
  # Everforest for all GTK apps (Thunar, file dialogs, ...). The Green variant
  # uses the same #272e33 background and #a7c080 accent as the rest of the setup.
  # xsettingsd only provides Xft/DPI, so GTK falls back to these settings.ini values.
  gtk = {
    enable = true;
    theme = {
      name = "Everforest-Green-Dark";
      package = pkgs.everforest-gtk-theme;
    };
    iconTheme = {
      name = "Everforest-Dark";
      package = pkgs.everforest-gtk-theme;
    };
    # The theme ships a gtk-4.0 variant, so theme GTK 4 apps as well.
    gtk4.theme = config.gtk.theme;
  };

  # Let Qt apps (copyq, keepassxc, kate, ...) follow the GTK theme: dialogs,
  # fonts, icons and, on Qt 6, the color palette.
  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  # The Everforest icon theme inherits from Yaru; without it, missing icons
  # fall back straight to hicolor.
  home.packages = [pkgs.yaru-theme];
}
