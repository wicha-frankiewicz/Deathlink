draw_set_font(fntMenu);
draw_set_valign(fa_bottom);
draw_set_halign(fa_center);

var zoom_scale = 1280 / camera_get_view_width(view_camera[0]);
//show_debug_message(zoom_scale);

var ui_x1 = camera_get_view_x(view_camera[0]);
var ui_y1 = camera_get_view_y(view_camera[0]);

var ui_x2 = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0]);
var ui_y2 = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])/10;



//draw ui bg
//draw_rectangle_color(ui_x1, ui_y1, ui_x2, ui_y2, ui_col, ui_col, ui_col, ui_col, false);
draw_sprite_ext(sAct_1_UI, image_index, ui_x1, ui_y1, 1/zoom_scale, 1/zoom_scale, 0, c_white, 1);

//draw the act text
var text_x = ui_x1 + string_width(act_text)/(1.4*zoom_scale);
var text_y = ui_y2;

draw_text_transformed_color(text_x, text_y, act_text, 1/zoom_scale, 1/zoom_scale, 0, text_col, text_col, text_col, text_col, 1)

//draw stage text
var stage_text = "";
if level_type == 0 {
	stage_text = string(act) + "-" + string(level);
}
else {
	stage_text = string_repeat("?", level);
}
text_x = ui_x2 - string_width(stage_text)/zoom_scale;
draw_text_transformed_color(text_x, text_y, stage_text, 1/zoom_scale, 1/zoom_scale, 0, text_col, text_col, text_col, text_col, 1);

//draw ui centre text
var ui_centre_text = "";
text_x = ui_x2 - 640/zoom_scale;

if level_type == 0 {
	ui_centre_text = level_text[level_type, level-1];
	draw_text_transformed_color(text_x, text_y, ui_centre_text, 1/zoom_scale, 1/zoom_scale, 0, text_col, text_col, text_col, text_col, 1);
}
else if level_type == 1 {
	level_timer_seconds = round(level_timer/60 * 100) / 100;
	if level_timer_seconds > 0 {
		draw_text_transformed_color(text_x, text_y, string(level_timer_seconds), 1/zoom_scale, 1/zoom_scale, 0, time_col, time_col, time_col, time_col, 1);
	}
	else {
		draw_text_transformed_color(text_x, text_y, "0.00", 1/zoom_scale, 1/zoom_scale, 0, time_col, time_col, time_col, time_col, 1);
	}
}

//fast glitch effect 

if glitch_cutscene {
	if glitch_cutscene_timer % 3 == 0 {
		glitch_col_1 = make_color_rgb(irandom(255), irandom(255), irandom(255));
		glitch_col_2 = make_color_rgb(irandom(255), irandom(255), irandom(255));
		glitch_col_3 = make_color_rgb(irandom(255), irandom(255), irandom(255));
		glitch_col_4 = make_color_rgb(irandom(255), irandom(255), irandom(255));
	}
	if glitch_cutscene_timer % random_timer_1 == 0 {
		random_timer_1 = irandom_range(5, 50);
		glitch_x1 = irandom(2000);
	}
	if glitch_cutscene_timer % random_timer_2 == 0 {
		random_timer_2 = irandom_range(5, 50);
		glitch_y1 = irandom(1000);
	}
	if glitch_cutscene_timer % random_timer_3 == 0 {
		random_timer_3 = irandom_range(5, 100);
		glitch_x2 = irandom_range(500, 1000);
	}
	if glitch_cutscene_timer % random_timer_4 == 0 {
		random_timer_4 = irandom_range(5, 15);
		glitch_text_x = irandom_range(0, 1000);
		glitch_text_y = irandom_range(0, 1000);
		glitch_text_scale = random_range(1, 20);
		
	}
	
	draw_rectangle_color(glitch_x1, 0, glitch_x1 + 50, 1000, glitch_col_1, glitch_col_1, glitch_col_1, glitch_col_1, false);
	draw_rectangle_color(0, glitch_y1, 2000, glitch_y1 + 10, glitch_col_2, glitch_col_2, glitch_col_2, glitch_col_2, false);
	draw_rectangle_color(glitch_x2, 0, glitch_x2 + 200, 1000, glitch_col_3, glitch_col_3, glitch_col_3, glitch_col_3, false);
	draw_text_transformed_color(glitch_text_x, glitch_text_y, "DIE", glitch_text_scale, glitch_text_scale, 0, glitch_col_4, glitch_col_4, glitch_col_4, glitch_col_4, 1);
}


//slower glitch effect

if room_transition_timer > 0 || camera_zoom_timer > 0 || instance_exists(oMenu) {
	exit;	
}

if global.act == 1.5 {
		if glitch_cutscene_timer % 3 == 0 {
		glitch_col_1 = make_color_rgb(irandom(255), irandom(255), irandom(255));
		glitch_col_2 = make_color_rgb(irandom(255), irandom(255), irandom(255));
		glitch_col_3 = make_color_rgb(irandom(255), irandom(255), irandom(255));
		glitch_col_4 = make_color_rgb(irandom(255), irandom(255), irandom(255));
	}
	if glitch_timer % random_timer_1 == 0 {
		random_timer_1 = irandom_range(5, 1500);
		glitch_x1 = irandom(2000);
		glitch_draw_frames_1 = irandom_range(5, 30);
	}
	if glitch_timer % random_timer_2 == 0 {
		random_timer_2 = irandom_range(5, 1500);
		glitch_y1 = irandom(1000);
		glitch_draw_frames_2 = irandom_range(5, 30);
	}
	if glitch_timer % random_timer_3 == 0 {
		random_timer_3 = irandom_range(5, 1500);
		glitch_x2 = irandom_range(500, 1000);
		glitch_draw_frames_3 = irandom_range(5, 30);
	}
	if glitch_timer % random_timer_4 == 0 {
		random_timer_4 = irandom_range(5, 1500);
		glitch_text_x = irandom_range(0, 1000);
		glitch_text_y = irandom_range(0, 1000);
		glitch_text_scale = random_range(1, 20);
		glitch_draw_frames_4 = irandom_range(5, 30);
		
	}
	
	glitch_timer++;
	
	glitch_draw_frames_1--;
	glitch_draw_frames_2--;
	glitch_draw_frames_3--;
	glitch_draw_frames_4--;
	
	if glitch_draw_frames_1 > 0 {
		draw_rectangle_color(glitch_x1, 0, glitch_x1 + 50, 1000, glitch_col_1, glitch_col_1, glitch_col_1, glitch_col_1, false);
	}
	if glitch_draw_frames_2 > 0 {
		draw_rectangle_color(0, glitch_y1, 2000, glitch_y1 + 10, glitch_col_2, glitch_col_2, glitch_col_2, glitch_col_2, false);
	}
	if glitch_draw_frames_3 > 0 {
		draw_rectangle_color(glitch_x2, 0, glitch_x2 + 200, 1000, glitch_col_3, glitch_col_3, glitch_col_3, glitch_col_3, false);
	}
	if glitch_draw_frames_4 > 0 {
		draw_text_transformed_color(glitch_text_x, glitch_text_y, "DIE", glitch_text_scale, glitch_text_scale, 0, glitch_col_4, glitch_col_4, glitch_col_4, glitch_col_4, 1);
	}
}
