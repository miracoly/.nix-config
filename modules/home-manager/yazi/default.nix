{lib, ...}: let
  everforest = import ../everforest-palette.nix;

  # Nerd Font glyph from its hex code point, e.g. "e5ff" -> folder icon.
  glyph = code: builtins.fromJSON ''"\u${code}"'';

  # Same icons as yazi's built-in dirs list, only recolored.
  specialDirs = {
    ".config" = "e5fc";
    ".git" = "e5fb";
    ".github" = "e5fd";
    ".npm" = "e5fa";
    "Desktop" = "f108";
    "Development" = "e70c";
    "Documents" = "f401";
    "Downloads" = "f498";
    "Library" = "eb9c";
    "Movies" = "f447";
    "Music" = "f025";
    "Pictures" = "e244";
    "Public" = "f42b";
    "Videos" = "f447";
  };
in {
  # Terminal file manager. Its UI uses the terminal's ANSI colors, so it picks
  # up the Everforest palette from kitty without a theme of its own.
  programs.yazi = {
    enable = true;
    # Shell wrapper that cds into the last directory when yazi quits.
    enableZshIntegration = true;
    shellWrapperName = "y";

    # Directories in green like Everforest's Directory highlight in Neovim,
    # instead of yazi's hardcoded light blue folder icons.
    theme = with everforest; {
      icon = {
        prepend_dirs =
          lib.mapAttrsToList (name: code: {
            inherit name;
            text = glyph code;
            fg = green;
          })
          specialDirs;
        prepend_conds = [
          {
            "if" = "dir & hovered";
            text = glyph "e5fe";
            fg = green;
          }
          {
            "if" = "dir";
            text = glyph "e5ff";
            fg = green;
          }
        ];
      };
      filetype.prepend_rules = [
        # Keep the built-in red marker for dummy directories ahead of the green.
        {
          url = "*/";
          is = "dummy";
          bg = red;
        }
        {
          url = "*/";
          fg = green;
        }
      ];
    };
  };
}
