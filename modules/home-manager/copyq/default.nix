{lib, ...}: let
  everforest = import ../everforest-palette.nix;

  # copyq.conf references palette colors as @name@ placeholders in [Theme].
  placeholders = lib.attrNames everforest;
  copyqConf =
    builtins.replaceStrings
    (map (name: "@${name}@") placeholders)
    (map (name: everforest.${name}) placeholders)
    (builtins.readFile ./copyq.conf);
in {
  services.copyq.enable = true;
  home.file = {
    copyq.text = copyqConf;
    copyq.target = ".config/copyq/copyq.conf";

    copyq-commands.source = ./copyq-commands.ini;
    copyq-commands.target = ".config/copyq/copyq-commands.ini";
  };
}
