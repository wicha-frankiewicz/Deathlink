
draw_set_font(fntTitle);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);


var title = "Death Link";

width = string_width(title);
height = string_height(title);

//x position is centred
//y position is nar the top of the screen
posX = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2;
posY = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])/5;

draw_text_color(posX, posY, title, col, col, col, col, 0.8);

