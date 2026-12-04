_: {
  # Terminal file manager. Its UI uses the terminal's ANSI colors, so it picks
  # up the Everforest palette from kitty without a theme of its own.
  programs.yazi = {
    enable = true;
    # Shell wrapper that cds into the last directory when yazi quits.
    enableZshIntegration = true;
    shellWrapperName = "y";
  };
}
