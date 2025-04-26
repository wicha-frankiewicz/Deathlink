if oAct_1_UI.level_type == 1 {
	image_index = 1;
	
	hue += 1;
	if hue > 255 {
		hue = 0;
	}
	//show_debug_message(pos_array);
	
	for (var i = array_length(pos_array); i > 0; i--) {
		pos_array[i] = pos_array[i-1];
		pos_array[0] = [x, y];
	}
	
	var pos_array_copy = array_create(16, 0);
	for (var i = 0; i < array_length(pos_array_copy); i++) {
		pos_array_copy[i] = pos_array[i];
	}
	pos_array = pos_array_copy;
}