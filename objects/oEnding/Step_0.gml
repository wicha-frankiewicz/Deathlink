get_menu_inputs();

if spaceKeyPressed && !instance_exists(oSceneTransition) {
	var transition = instance_create_depth(0, 0, -999, oSceneTransition);
	transition.destination_room = rTitlescreen;
}