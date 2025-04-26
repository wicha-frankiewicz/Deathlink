get_menu_inputs();


if room == rTitlescreen || instance_exists(oSceneTransition) || instance_exists(oTextbox) || global.cutscene {
	exit;	
}

if escKeyPressed {
	if !instance_exists(oMenu) {
		instance_create_depth(0, 200, -999, oMenu);
	}
}