{lib, ...}: let
  everforest = import ../everforest-palette.nix;

  # Search hits are drawn on top of the page, so they need alpha or they hide
  # the text. GTK3 does not parse #rrggbbaa, hence rgba() built from the palette.
  rgba = hex: alpha: let
    channel = i: toString (lib.fromHexString (builtins.substring i 2 hex));
  in "rgba(${channel 1},${channel 3},${channel 5},${alpha})";
in {
  programs.zathura = {
    enable = true;
    options = with everforest; {
      default-bg = bg0;
      default-fg = fg;

      statusbar-bg = bg1;
      statusbar-fg = fg;
      inputbar-bg = bg0;
      inputbar-fg = fg;

      notification-bg = bg1;
      notification-fg = fg;
      notification-error-bg = red;
      notification-error-fg = bg0;
      notification-warning-bg = yellow;
      notification-warning-fg = bg0;

      completion-bg = bg1;
      completion-fg = fg;
      completion-group-bg = bg2;
      completion-group-fg = green;
      completion-highlight-bg = green;
      completion-highlight-fg = bg0;

      # All hits yellow, the current hit orange: green is too close to yellow
      # at 50% on white pages to tell them apart.
      highlight-color = rgba yellow "0.5";
      highlight-active-color = rgba orange "0.5";
      # Link hint numbers sit on the highlight color.
      highlight-fg = bg0;

      index-bg = bg0;
      index-fg = fg;
      index-active-bg = green;
      index-active-fg = bg0;

      # Avoid a white flash while pages render.
      render-loading-bg = bg0;
      render-loading-fg = fg;

      # Digital signature info boxes, 0.9 alpha like zathura's defaults.
      signature-success-color = rgba green "0.9";
      signature-warning-color = rgba yellow "0.9";
      signature-error-color = rgba red "0.9";

      # Recolor stays off (toggle with Ctrl+r); when on, pages use the palette.
      recolor-darkcolor = fg;
      recolor-lightcolor = bg0;
    };
    extraConfig = ''
      set selection-clipboard clipboard
    '';
  };
}
