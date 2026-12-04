{lib, ...}: let
  everforest = import ../everforest-palette.nix;
in {
  services.flameshot = {
    enable = true;
    settings.General = with everforest; {
      # Selection frame and tool buttons use the green accent; flameshot picks
      # the icon color itself, so the light green gets dark icons.
      uiColor = green;
      # Active button and other contrast elements: dark bg0, as elsewhere on green.
      contrastUiColor = bg0;
      # Red stands out on most screenshots and matches the usual "mark this" color.
      drawColor = red;
      # Color wheel of the drawing tools (counter-clockwise from the right).
      # "picker" keeps the custom color dialog; bg0 and fg cover light and dark
      # screenshots. Flameshot reads a comma-separated list, the ini generator
      # does not take Nix lists, so join it to one string.
      userColors = lib.concatStringsSep ", " [
        "picker"
        red
        orange
        yellow
        green
        aqua
        fg
        bg0
      ];

      # Carried over from the former hand-made flameshot.ini. The file is now
      # read-only, so tool changes no longer persist between captures.
      savePath = "/home/mira/Pictures";
      drawThickness = 4;
      drawFontSize = 14;
      drawPixelateSize = 1;
      contrastOpacity = 188;
      showSelectionGeometryHideTime = 2967;
    };
  };
}
