draw_set_font(fntMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);

ui_x1 = camera_get_view_x(view_camera[0]);
ui_y1 = camera_get_view_y(view_camera[0]);

ui_x2 = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0]);
ui_y2 = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])/10;

//draw ui bg
draw_rectangle_color(ui_x1, ui_y1, ui_x2, ui_y2, ui_col, ui_col, ui_col, ui_col, false);

//draw the act text
text_x = ui_x1 + string_width(act_text)/1.4;
text_y = ui_y2/2;
draw_text_color(text_x, text_y, act_text, text_col, text_col, text_col, text_col, 1);

//draw stage text
if level_type == 0 {
	stage_text = string(act) + "-" + string(level);
}
else {
	stage_text = string_repeat("?", level);
}
text_x = ui_x2 - string_width(stage_text);
draw_text_color(text_x, text_y, stage_text, text_col, text_col, text_col, text_col, 1);

//draw ui centre text
ui_centre_text = level_text[level_type, level-1];
text_x = ui_x2/1.85;
draw_text_color(text_x, text_y, ui_centre_text, text_col, text_col, text_col, text_col, 1);

//show_debug_message(string(level));
