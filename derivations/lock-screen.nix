{
  i3lock-color,
  i3lock-fancy-rapid,
  lib,
  writeShellApplication,
}:
# Blurred lock screen with an Everforest-colored unlock indicator.
#
# Plain i3lock hardcodes the indicator colors, so i3lock-fancy-rapid is built
# against i3lock-color instead. It passes every argument after "radius times"
# through to i3lock. i3lock-color uses the same "i3lock" PAM service.
let
  everforest = import ../modules/home-manager/everforest-palette.nix;

  # i3lock-color expects rrggbb[aa] without the leading "#".
  color = hex: alpha: "${lib.removePrefix "#" hex}${alpha}";

  fancy-rapid = i3lock-fancy-rapid.override {i3lock = i3lock-color;};

  args = with everforest; [
    "--inside-color=${color bg0 "aa"}"
    "--ring-color=${color green "ff"}"
    # Dark segments cut visibly into the green ring while typing.
    "--keyhl-color=${color bg0 "ff"}"
    "--bshl-color=${color orange "ff"}"
    "--insidever-color=${color bg0 "aa"}"
    "--ringver-color=${color aqua "ff"}"
    "--insidewrong-color=${color bg0 "aa"}"
    "--ringwrong-color=${color red "ff"}"
    "--line-color=00000000"
    "--separator-color=00000000"
    "--verif-color=${color fg "ff"}"
    "--wrong-color=${color red "ff"}"
    # The text baseline sits on the indicator center, so the text looks too
    # high. Shift it down by about half a cap height of the default 28pt font.
    # Each state has its own position: verifying, wrong password, and
    # "No input" (backspace on an empty field), which uses status-pos.
    "--verif-pos=ix:iy+r/8"
    "--wrong-pos=ix:iy+r/8"
    "--status-pos=ix:iy+r/8"
  ];
in
  writeShellApplication {
    name = "lock-screen";
    text = ''
      exec ${fancy-rapid}/bin/i3lock-fancy-rapid 5 3 ${lib.escapeShellArgs args} "$@"
    '';
  }
