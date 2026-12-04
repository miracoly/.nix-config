_: let
  everforest = import ../everforest-palette.nix;
in {
  # Standalone lazygit. Inside LazyVim, lazygit gets a theme generated from the
  # Neovim colorscheme instead, which is Everforest as well.
  programs.lazygit = {
    enable = true;
    settings.gui.theme = with everforest; {
      activeBorderColor = [green "bold"];
      inactiveBorderColor = [grey1];
      searchingActiveBorderColor = [yellow "bold"];
      optionsTextColor = [green];
      selectedLineBgColor = [bg2];
      inactiveViewSelectedLineBgColor = [bg1];
      cherryPickedCommitFgColor = [bg0];
      cherryPickedCommitBgColor = [aqua];
      markedBaseCommitFgColor = [bg0];
      markedBaseCommitBgColor = [yellow];
      unstagedChangesColor = [red];
      defaultFgColor = [fg];
    };
  };
}
