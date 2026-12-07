{ ... }:

{
  programs.noctalia = {
    enable = true;

    settings = {
      bar.default = {
        position = "top";

        margin_ends = 60;
        margin_edge = 5;

        thickness = 38;
        radius = 16;
        concave_edge_corners = false;

        background_opacity = 0.85;
        compositor_blur = true;

        shadow = true;
        reserve_space = true;
      };
    };
  };
}