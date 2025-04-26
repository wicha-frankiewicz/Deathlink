get_menu_inputs();

if f4KeyPressed {
	window_set_fullscreen(!window_get_fullscreen());	
}

if room == rTitlescreen || instance_exists(oSceneTransition) || instance_exists(oTextbox) || global.cutscene {
	exit;	
}

if escKeyPressed {
	if !instance_exists(oMenu) {
		instance_create_depth(0, 200, -999, oMenu);
	}
}

