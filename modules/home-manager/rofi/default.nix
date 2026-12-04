{
  config,
  pkgs,
  rofi-themes-collection,
  ...
}: let
  everforest = import ../everforest-palette.nix;
  inherit (config.lib.formats.rasi) mkLiteral;
in {
  programs.rofi = {
    enable = true;
    font = "JetBrainsMonoNLNerdFont 24";
    # Upstream squared everforest theme, adjusted to the shared dark hard palette.
    theme = {
      "@import" = "${rofi-themes-collection}/themes/squared-everforest.rasi";
      "*" = with everforest; {
        # The upstream theme hardcodes FiraCode, which would override `font` above.
        inherit (config.programs.rofi) font;
        bg0 = mkLiteral bg0;
        bg1 = mkLiteral bg1;
        urgent-color = mkLiteral red;
      };
      # Upstream fixes the width to 480px, far too narrow for a 24pt font.
      window.width = mkLiteral "50%";
    };
    plugins = with pkgs; [
      rofi-calc
      rofi-power-menu
      rofimoji
    ];
  };
}
