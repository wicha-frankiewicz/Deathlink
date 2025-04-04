/// @description Insert description here
// You can write your code in this editor
draw_set_font(fntMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);

x = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2;
y = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])/2;

for (var i = 0; i < array_length(option[menu_level]); i++) {
	y_pos = y + i*option_y_offset;
	if pos == i {
		text_col = highlight;
	}
	else {
		text_col = col_default;
	}
	draw_text_color(x, y_pos, option[menu_level, i], text_col, text_col, text_col, text_col, 1);
}