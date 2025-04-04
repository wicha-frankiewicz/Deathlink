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
text_x = ui_x2/16;
text_y = ui_y2/2;
draw_text_color(text_x, text_y, act_text, text_col, text_col, text_col, text_col, 1);

//draw stage text
stage_text = string(act) + "-" + string(level);
text_x = ui_x2/1.04;
draw_text_color(text_x, text_y, stage_text, text_col, text_col, text_col, text_col, 1);

//draw ui centre text
ui_centre_text = level_text[act-1, level-1];
text_x = ui_x2/2;
draw_text_color(text_x, text_y, ui_centre_text, text_col, text_col, text_col, text_col, 1);

