if level_type == 1 && !level_was_completed {
	level_timer--;	
}

if room_transition_timer >= 0 {
	room_transition_timer--;	
}

if level_timer == 0 {
	camera_zoom_timer = camera_zoom_frames;
}
if level_complete {
	level_was_completed = true;
	level_complete = false;
	camera_zoom_timer = camera_zoom_frames;	
}

camera_zoom_timer--;

if level_was_completed && camera_zoom_timer < 0 {
	level_was_completed = false;
	level++;
	room_goto_next();
}
else if level_timer < 0 && camera_zoom_timer < 0 {
	room_goto(room);
}	

if level_type == 1 {
	//camera controls
	var camera_width = oCameraBorderRight.bbox_left - oCameraBorderLeft.bbox_right;
	var camera_height = camera_width * (720/1280);
	camera_set_view_size(view_camera[0], camera_width, camera_height);
	camera_set_view_pos(view_camera[0], oCameraBorderLeft.bbox_right, oCameraBorderUp.bbox_bottom);
}

//determining the colour of the timer text
if level_timer % 20 == 0 {
	time_col = c_white;	
}
if (level_timer + 10) % 20 == 0 {
	time_col = make_color_rgb(230, 0, 0);	
}

if level_timer > 180 {
	time_col = c_white;	
}
if level_timer <= 0 {
	time_col = make_color_rgb(230, 0, 0);	
}


