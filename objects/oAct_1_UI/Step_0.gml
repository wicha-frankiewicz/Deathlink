
if glitch_cutscene || (level_type == 1 && (camera_zoom_timer > 0 || room_transition_timer > 0)){
	global.cutscene = true;	
}
else {
	global.cutscene = false;	
}




//when the player dies for the first time

//show_debug_message(room_get_name(room));

//workaround for some bug i cant fix

if instance_exists(oMenu) {
	exit;
}	


if level_type == 1 && (room = rAct_1_room_2a || room == rAct_1_room_3a || room == rAct_1_room_4a || room == rAct_1_room_5a || room == rAct_1_room_6a) {
	room_goto(rAct_1_dying_levels_init);	
}

ignore_death_timer--;


if level_type == 0 && act_1_died {
	act_1_died = false
	glitch_cutscene = true;
	glitch_cutscene_timer = glitch_cutscene_frames;	
}

if glitch_cutscene && glitch_cutscene_timer > 0 {
	//show_debug_message(glitch_cutscene_timer);
	glitch_cutscene_timer--;
}
else if glitch_cutscene && glitch_cutscene_timer <= 0 {
	glitch_cutscene = false;
	
	level_type = 1;
	level = 1;
	act_1_died = false;
	room_goto(rAct_1_dying_levels_init);	
}





if level_type == 1 {


	if level_type == 1 && !level_was_completed {
		level_timer--;	
	}


	if room_transition_timer >= 0 {
		room_transition_timer--;	
	}

	if level_timer == 0 && level_type == 1 {
		camera_zoom_timer = camera_zoom_frames;
	}
	if level_complete {
		level_was_completed = true;
		level_complete = false;
		camera_zoom_timer = camera_zoom_frames;	
	}

	camera_zoom_timer--;

	if level_was_completed && camera_zoom_timer < 0 {
		level_was_completed = false;
		level++;
		room_goto_next();
	}
	else if level_timer < 0 && camera_zoom_timer < 0 {
		room_goto(room);
	}	

	if level_type == 1 && instance_exists(oCameraBorderRight){
		//camera controls
		var camera_width = oCameraBorderRight.bbox_left - oCameraBorderLeft.bbox_right;
		var camera_height = camera_width * (720/1280);
		camera_set_view_size(view_camera[0], camera_width, camera_height);
		camera_set_view_pos(view_camera[0], oCameraBorderLeft.bbox_right, oCameraBorderUp.bbox_bottom);
	}

	//determining the colour of the timer text
	if level_timer % 20 == 0 {
		time_col = c_white;	
	}
	if (level_timer + 10) % 20 == 0 {
		time_col = make_color_rgb(230, 0, 0);	
	}

	if level_timer > 180 {
		time_col = c_white;	
	}
	if level_timer <= 0 {
		time_col = make_color_rgb(230, 0, 0);	
	}
}

//play sounds 
if glitch_cutscene && !audio_is_playing(sndGlitch) {
	audio_play_sound(sndGlitch, 1, false);	
}
else if !glitch_cutscene && audio_is_playing(sndGlitch) {
	audio_stop_sound(sndGlitch);	
}


if camera_zoom_timer > 0 && !audio_is_playing(sndLevelTransition) {
	audio_play_sound(sndLevelTransition, 1, false, 0.25, 1.5, 1.25);	
	audio_stop_sound(sndAlarm);
}

if level_type == 1 && level_timer <= 180 && !audio_is_playing(sndAlarm) && !audio_is_playing(sndLevelTransition) && !global.cutscene{
	audio_play_sound(sndAlarm, 1, false, 0.25, 0, 1.75);	
}
