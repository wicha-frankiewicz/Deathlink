get_menu_inputs();

//determine new menu position

pos += downKeyPressed - upKeyPressed;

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
					room_goto(rAct_2_room_1);
					break;
				//"settings" selected
				case 1:
				instance_create_depth(0, 0, -100, oAct_1_UI);
				room_goto(rAct_1_room_6b);
					break;
				//"achievements" selected
				case 2:
				init_globals_act_2();
				room_goto(rAct_2_room_10);
					break;
				//"exit" selected
				case 3:
					game_end();
					break;
			}
			break;
	}
}
