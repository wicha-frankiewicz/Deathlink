if place_meeting(x, y, oPlayer_act1) {
	if room != rAct_1_room_6a {
		oAct_1_UI.level++;
		room_goto_next();
	}
	else {
		global.act_1_deathless = true;
		init_globals_act_2();
		if !instance_exists(oSceneTransition) {
			var transition = instance_create_depth(0 ,0, -999, oSceneTransition);
			transition.destination_room = rAct_3_init;
			transition.black_frames = 120;
		}
	}	
	
}