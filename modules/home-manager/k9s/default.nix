{config, ...}: {
  programs.k9s = {
    enable = true;
    # Everforest skin shipped with k9s itself (from the upstream skins/ dir).
    skins.everforest-dark = "${config.programs.k9s.package}/share/k9s/skins/everforest-dark.yaml";
    settings.k9s.ui.skin = "everforest-dark";
  };
}
