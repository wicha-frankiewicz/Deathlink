
x = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2;
y = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])/2;

draw_set_font(fntMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);

draw_text(x, y - 100, "Ending Achieved: " + global.ending);
draw_text(x, y + 100, "Endings found: " + string(global.endings_found) + "/6");