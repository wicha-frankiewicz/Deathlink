var _s = id;

if instance_exists(oMenu) {
	frame_delay_timer = frame_delay_frames;	
}

if  oPlayer_act2.interacting_with == text_id && !instance_exists(oSceneTransition) && !instance_exists(oMenu) && oPlayer_act2.spaceKeyPressed && distance_to_object(oPlayer_act2) < 50 && !instance_exists(oTextbox) && frame_delay_timer <= 0 {
	frame_delay_timer = frame_delay_frames;
	create_textbox(text_id);
}
else if !instance_exists(oTextbox) && frame_delay > 0 {
	frame_delay_timer--;	
}

//move the sprite if it is set to
if move_frames > 0 {
	x += move_x;
	y += move_y;
	move_frames--;	
}
else {
	move_x = 0;
	move_y = 0;
}

