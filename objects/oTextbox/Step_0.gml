frame++;

r_intensity = 65*sin(frame/4)*sin(frame/4) + 190;

highlight = make_color_rgb(r_intensity, 255, 0);

col = highlight;