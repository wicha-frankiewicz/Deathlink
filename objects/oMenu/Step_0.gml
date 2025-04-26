get_menu_inputs();

if menu_level != 0 {
	above_text = "Are you sure?";	
}
else {
	above_text = "";	
}

if global.act == 1.5 {
	if menu_level == 1 {
		below_text = "You can also press R to restart";	
	}
	else if menu_level == 2 {
		below_text = "You can skip the level if its too hard";	
	}
	else if menu_level == 3 {
		below_text = "You will lose all your progress";	
	}
	else {
		below_text = "";
	}
}
else {
	if menu_level == 1 {
		below_text = "You will lose all your progress";	
	}
	else {
		below_text = "";	
	}
}

frames++;

if instance_exists(oSceneTransition) {
	exit;	
}

if escKeyPressed {
	switch menu_level {
		case 0: 
			instance_destroy();
			break;
		case 1:
			menu_level--;
			break;
	}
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

r_intensity = 65*sin(frames/4)*sin(frames/4) + 190;

highlight = make_color_rgb(r_intensity, 255, 0);

//select options

switch (global.act) {
	
	case 1:
	case 2:
	case 3:
		if(spaceKeyPressed) {
			switch(menu_level) {
		
				//start menu on title screen
				case 0:
					switch(pos) {
						//"resume game" selected
						case 0:
							instance_destroy();
							break;
						//"return to title screen" selected
						case 1:
							menu_level = 1;
							pos = 0;
							break;
					}
					break;
			
				//confirm title screen
				case 1:
					switch(pos) {
						case 0:
							audio_play_sound(sndNewGame, 1, false, 0.5);
							var transition = instance_create_depth(0, 0, -999, oSceneTransition);
							transition.destination_room = rTitlescreen;
							break;
					
						case 1:
							menu_level = 0;
							break;
					}
					break;
			}
		}
		break;
		
	//menu for the dying levels in act 1
	case 1.5:
		if(spaceKeyPressed) {
			switch(menu_level) {
		
				//start menu on title screen
				case 0:
					switch(pos) {
						//"resume game" selected
						case 0:
							instance_destroy();
							break;
						//"restart level" selected
						case 1:
							menu_level = 1;
							pos = 0;
							break;
						//"skip level" selected
						case 2:
							menu_level = 2;
							pos = 0;
							break;
						//"return to title screen" selected
						case 3: 
							menu_level = 3;
							pos = 0;
							break;
					}
					break;
				//confirm title screen for "retry level"
				case 1:
					switch(pos) {
						case 0:
							oAct_1_UI.level_timer = 1;
							instance_destroy();
							break;
					
						case 1:
							menu_level = 0;
							break;
					}
					break;
					
				//confirm title screen for "skip level"
				case 2:
					switch(pos) {
						case 0:
							if room == rAct_1_room_6b {
								instance_destroy(oAct_1_UI);
								instance_destroy(oCameraBorderLeft);
								instance_destroy(oCameraBorderRight);
								instance_destroy(oCameraBorderUp);
								room_goto(rAct_2_init);
							}
							else {
								oAct_1_UI.level_complete = true;
								instance_destroy();
							}
							break;
					
						case 1:
							menu_level = 0;
							break;
					}
					break;
				//confirm title screen for "return to title screen"
				case 3:
					switch(pos) {
						case 0:
							audio_play_sound(sndNewGame, 1, false, 0.5);
							var transition = instance_create_depth(0, 0, -999, oSceneTransition);
							transition.destination_room = rTitlescreen;
							instance_destroy();
							break;
					
						case 1:
							menu_level = 0;
							break;
					}
					break;
			}
		}
		break;
}
