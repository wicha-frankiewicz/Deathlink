if oAct_1_UI.camera_zoom_timer > 0 && oAct_1_UI.level_type == 1 {
	if !zoom_setup {
		zoom_setup = true;
		y_vel = (oPlayer_act1.bbox_top - bbox_bottom)/(oAct_1_UI.camera_zoom_frames/2);
	}
	if abs(oPlayer_act1.bbox_top - bbox_bottom) <= 1 {
		y_vel = 0;
	}
	move_towards_point(x, oPlayer_act1.bbox_top + 8, y_vel);	
}
else if oAct_1_UI.room_transition_timer > 0 && oAct_1_UI.level_type == 1 {
	y_vel = (y - spawn_y)/(oAct_1_UI.room_transition_frames/10);
	if abs(y - spawn_y) <= 1 {
		y_vel = 0;
	}
	move_towards_point(spawn_x, spawn_y, y_vel);
}
else {
	hspeed = 0;
	vspeed = 0;
}