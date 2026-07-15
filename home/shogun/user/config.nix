let configDir = ../config;
in
{
  home.file = {
    ".config/hypr".source = "${configDir}/hypr";
    ".config/waybar".source = "${configDir}/waybar";
    ".config/foot".source = "${configDir}/foot";
    ".config/alacritty".source = "${configDir}/alacritty";
    ".config/niri".source = "${configDir}/niri"
  };
}
