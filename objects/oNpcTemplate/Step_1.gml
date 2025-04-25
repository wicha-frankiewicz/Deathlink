var _s = id;

if  oPlayer_act2.interacting_with == text_id && !instance_exists(oSceneTransition) && oPlayer_act2.spaceKeyPressed && distance_to_object(oPlayer_act2) < 50 && !instance_exists(oTextbox) && frame_delay == false {
	frame_delay = true;
	create_textbox(text_id);
}
else if !instance_exists(oTextbox) && frame_delay == true {
	frame_delay = false;	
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

