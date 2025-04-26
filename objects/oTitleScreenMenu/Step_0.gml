get_menu_inputs();

if instance_exists(oSceneTransition) {
	exit;	
}

//determine new menu position

pos += downKeyPressed - upKeyPressed;

if downKeyPressed - upKeyPressed != 0 {
	audio_play_sound(sndSwitchSelect, 1, false);	
}

if pos >= array_length(option[menu_level]) {
	pos = 0;
}
else if pos < 0 {
	pos = array_length(option[menu_level]) - 1;
}

//option highlight colour

r_intensity = 65*sin(oGameTitle.frames/4)*sin(oGameTitle.frames/4) + 190;

highlight = make_color_rgb(r_intensity, 255, 0);

//select options

if(spaceKeyPressed) {
	switch(menu_level) {
		
		//start menu on title screen
		case 0:
			switch(pos) {
				//"new game" selected
				case 0:
					audio_play_sound(sndNewGame, 1, false, 0.5);
					var transition = instance_create_depth(0, 0, -999, oSceneTransition);
					transition.destination_room = rAct_1_room_1a;
					break;
				//"settings" selected
				case 1:
				instance_create_depth(0, 0, -100, oAct_1_UI);
				room_goto(rAct_1_room_6a);
					break;
				//"achievements" selected
				case 2:
				init_globals_act_2();
				room_goto(rAct_2_room_1);
					break;
				//"exit" selected
				case 3:
					game_end();
					break;
			}
			break;
	}
}
