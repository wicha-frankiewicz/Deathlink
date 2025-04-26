if dying_levels_setup {
	x = oPlayer_act1.bbox_left + 8;
}
else {
	x = spawn_x;
	dying_levels_setup = true;	
	oAct_1_UI.room_transition_timer = 0;
}

zoom_setup = false;
