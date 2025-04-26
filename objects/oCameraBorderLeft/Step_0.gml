if oAct_1_UI.camera_zoom_timer > 0  && oAct_1_UI.level_type == 1 {
	if !zoom_setup {
		zoom_setup = true;
		x_vel = (oPlayer_act1.bbox_left - bbox_right)/(oAct_1_UI.camera_zoom_frames/2);
	}
	if abs(oPlayer_act1.bbox_left - bbox_right) <= 1 {
		x_vel = 0;
	}
	move_towards_point(oPlayer_act1.bbox_left + 8, y, x_vel);	
}
else if oAct_1_UI.room_transition_timer > 0 && oAct_1_UI.level_type == 1 {
	x_vel = (x - spawn_x)/(oAct_1_UI.room_transition_frames/10);
	if abs(x - spawn_x) <= 1 {
		x_vel = 0;
	}
	move_towards_point(spawn_x, spawn_y, x_vel);
}
else {
	hspeed = 0;
	vspeed = 0;
}