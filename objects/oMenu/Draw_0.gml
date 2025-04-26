depth = -100;


draw_set_font(fntMenu);
draw_set_valign(fa_bottom);
draw_set_halign(fa_center);

x = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2;
y = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])/2;

//dynamically get menu width and height
var option_length = array_length(option[menu_level])

var new_width = 0;
for (var i = 0; i < option_length; i++) {
	var option_width = string_width(option[menu_level, i]);
	new_width = max(new_width, option_width);
}

width = new_width + 2*option_border;
height = option_border*2 + string_height(option[0, 0]) + (option_length-1)*option_y_offset;

if menu_level != 0 {
	width = 640;
	height = 360;
}


draw_sprite_ext(sprite_index, image_index, x, y, width/sprite_width, height/sprite_height, 0, c_white, 1);

//draw option text
for (var i = 0; i < array_length(option[menu_level]); i++) {
	if pos == i {
		var text_col = highlight;
	}
	else {
		var text_col = col_default;
	}
	draw_text_color(x, y + option_y_offset*i - 36*(array_length(option[menu_level]) - 2), option[menu_level, i], text_col, text_col, text_col, text_col, 1);
	
	draw_text(x, y - 70, above_text);
	draw_text_ext_transformed(x, y + 90, below_text, 0, 999, 0.5, 0.5, 0);
}