if level_type == 1 {
	level_timer = level_frames[level - 1];
	camera_zoom_timer = 0;
	room_transition_timer = room_transition_frames;
}

ignore_death_timer = ignore_death_frames;