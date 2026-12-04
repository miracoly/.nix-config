{pkgs, ...}: let
  everforest = import ../everforest-palette.nix;

  themeId = "everforest-dark-hard@nix-config";

  # Static WebExtension theme built from the shared palette: colors only,
  # no scripts and no permissions.
  manifest = {
    manifest_version = 2;
    name = "Everforest Dark Hard";
    version = "1.0";
    browser_specific_settings.gecko.id = themeId;
    theme.colors = with everforest; {
      frame = bg0;
      frame_inactive = bg0;
      tab_background_text = grey2;
      tab_selected = bg1;
      tab_text = fg;
      tab_line = green;
      toolbar = bg1;
      toolbar_text = fg;
      toolbar_top_separator = bg0;
      toolbar_bottom_separator = bg0;
      toolbar_vertical_separator = bg2;
      toolbar_field = bg0;
      toolbar_field_text = fg;
      toolbar_field_border = bg2;
      toolbar_field_focus = bg0;
      toolbar_field_text_focus = fg;
      toolbar_field_border_focus = green;
      button_background_hover = bg2;
      button_background_active = bg3;
      icons = fg;
      icons_attention = green;
      sidebar = bg0;
      sidebar_text = fg;
      sidebar_highlight = green;
      sidebar_highlight_text = bg0;
      sidebar_border = bg2;
      popup = bg1;
      popup_text = fg;
      popup_border = bg2;
      popup_highlight = green;
      popup_highlight_text = bg0;
    };
  };

  # Home Manager links share/mozilla/extensions/<app id>/ into the profile.
  everforestTheme =
    pkgs.runCommand "thunderbird-theme-everforest-dark-hard" {
      nativeBuildInputs = [pkgs.zip];
      manifestJson = builtins.toJSON manifest;
      passAsFile = ["manifestJson"];
    } ''
      mkdir src
      cp "$manifestJsonPath" src/manifest.json
      dir="$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
      mkdir -p "$dir"
      (cd src && zip -qX "$dir/${themeId}.xpi" manifest.json)
    '';
in {
  programs.thunderbird = {
    enable = true;

    profiles.miracoly = {
      isDefault = true;
      # Thunderbird ignores extensions.activeThemeID for sideloaded themes,
      # so enable the theme once by hand in the Add-ons Manager.
      extensions = [everforestTheme];
    };
  };
}
