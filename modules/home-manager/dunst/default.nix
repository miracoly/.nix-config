_: let
  everforest = import ../everforest-palette.nix;

  # Dunst urgency section: shared background, own text and frame color.
  urgency = {
    foreground,
    frame,
  }: {
    background = everforest.bg0;
    highlight = everforest.green;
    frame_color = frame;
    inherit foreground;
  };
in {
  services.dunst = {
    enable = true;
    settings = with everforest; {
      global.separator_color = "frame";
      urgency_low = urgency {
        foreground = grey2;
        frame = bg2;
      };
      urgency_normal = urgency {
        foreground = fg;
        frame = green;
      };
      urgency_critical = urgency {
        foreground = fg;
        frame = red;
      };
    };
  };
}
