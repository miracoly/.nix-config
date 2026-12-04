_: let
  everforest = import ../everforest-palette.nix;

  # Nerd Font glyph from its code point, as in the yazi module.
  glyph = code: builtins.fromJSON ''"\u${code}"'';
in {
  # Look and layout only. Accounts live in a hand-written
  # ~/.config/aerc/accounts.conf (mode 0600) that is not part of this public
  # repo, so no accounts.email entries here. Without accounts Home Manager does
  # not generate accounts.conf and leaves the file alone.
  programs.aerc = {
    enable = true;

    extraConfig = {
      ui = {
        styleset-name = "everforest";

        threading-enabled = true;
        dirlist-tree = true;
        sidebar-width = 25;
        fuzzy-complete = true;

        # The border style only uses fg once the characters are set explicitly.
        border-char-vertical = "│";
        border-char-horizontal = "─";

        # Today: time only, this week: weekday, older: date.
        timestamp-format = "2006-01-02";
        this-day-time-format = "15:04";
        this-week-time-format = "Mon 15:04";
        this-year-time-format = "Jan 02";

        icon-new = glyph "f0e0"; # envelope
        icon-old = glyph "f0e0";
        icon-attachment = glyph "f0c6"; # paperclip
        icon-replied = glyph "f112"; # reply
        icon-forwarded = glyph "f064"; # share
        icon-flagged = glyph "f024"; # flag
        icon-marked = glyph "f00c"; # check
        icon-draft = glyph "f040"; # pencil
        icon-deleted = glyph "f1f8"; # trash
      };

      # Setting [filters] replaces aerc's defaults, so they are repeated here.
      # HTML is rendered to text (w3m inside the bundled html filter) and then
      # colorized, instead of opening the interactive w3m pager.
      filters = {
        "text/plain" = "colorize";
        "text/calendar" = "calendar";
        "message/delivery-status" = "colorize";
        "message/rfc822" = "colorize";
        "text/html" = "html | colorize";
        ".headers" = "colorize";
      };
    };

    # aerc ships no Everforest styleset. Default bg stays the terminal's, which
    # kitty already sets to Everforest bg0.
    stylesets.everforest = with everforest; {
      global = {
        "*.default" = true;
        "*.normal" = true;

        "default.fg" = fg;
        "error.fg" = red;
        "warning.fg" = yellow;
        "success.fg" = green;
        "title.fg" = green;
        "title.bold" = true;
        "header.fg" = green;
        "header.bold" = true;
        "spinner.fg" = green;

        "border.fg" = bg3;

        "tab.fg" = grey1;
        "tab.bg" = bg1;
        "tab.selected.fg" = bg0;
        "tab.selected.bg" = green;
        "tab.selected.bold" = true;

        "statusline_default.fg" = grey2;
        "statusline_default.bg" = bg1;
        "statusline_error.fg" = red;
        "statusline_error.bold" = true;
        "statusline_success.fg" = green;
        "statusline_success.bold" = true;

        # Read mail recedes, unread mail is bright and bold.
        "msglist_default.fg" = fg;
        "msglist_read.fg" = grey2;
        "msglist_unread.fg" = fg;
        "msglist_unread.bold" = true;
        "msglist_flagged.fg" = yellow;
        "msglist_flagged.bold" = true;
        "msglist_marked.fg" = aqua;
        "msglist_marked.bg" = bg1;
        "msglist_deleted.fg" = grey1;
        "msglist_result.fg" = orange;
        "msglist_result.bold" = true;
        "msglist_thread_context.fg" = grey1;
        "msglist_thread_folded.fg" = aqua;
        "msglist_gutter.bg" = bg1;
        "msglist_pill.bg" = bg3;
        "msglist_*.selected.bg" = bg2;
        "msglist_*.selected.bold" = true;

        "dirlist_default.fg" = grey2;
        "dirlist_unread.fg" = fg;
        "dirlist_unread.bold" = true;
        "dirlist_recent.fg" = aqua;
        "dirlist_*.selected.fg" = green;
        "dirlist_*.selected.bg" = bg2;
        "dirlist_*.selected.bold" = true;

        "part_*.fg" = grey2;
        "part_*.selected.fg" = fg;
        "part_*.selected.bg" = bg2;
        "part_switcher.bg" = bg1;

        "completion_default.fg" = fg;
        "completion_default.bg" = bg1;
        "completion_default.selected.fg" = bg0;
        "completion_default.selected.bg" = green;
        "completion_description.fg" = grey1;
        "completion_gutter.bg" = bg1;
        "completion_pill.bg" = bg3;

        "selector_default.fg" = fg;
        "selector_default.bg" = bg1;
        "selector_focused.fg" = bg0;
        "selector_focused.bg" = green;
        "selector_chooser.bold" = true;
      };

      # Colors of the colorize filter in the message viewer.
      viewer = {
        "url.fg" = aqua;
        "url.underline" = true;
        "header.fg" = green;
        "header.bold" = true;
        "signature.fg" = grey1;
        "diff_meta.bold" = true;
        "diff_chunk.fg" = aqua;
        "diff_chunk_func.fg" = aqua;
        "diff_chunk_func.bold" = true;
        "diff_add.fg" = green;
        "diff_del.fg" = red;
        "quote_*.fg" = grey1;
        "quote_1.fg" = grey2;
      };
    };
  };

  # Gmail serves its system folders under "[Gmail]/" (Drafts, Sent Mail,
  # All Mail, ...). This map drops the prefix so they sit next to the labels,
  # as Thunderbird shows them. No account data, so it can live in the repo;
  # accounts.conf points to it with
  #   folder-map = ~/.config/aerc/gmail-folder-map
  xdg.configFile."aerc/gmail-folder-map".text = ''
    * = [Gmail]/*
  '';
}
