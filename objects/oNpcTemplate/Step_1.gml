var _s = id;

if oPlayer_act2.spaceKeyPressed && distance_to_object(oPlayer_act2) < 50 && !instance_exists(oTextbox) && frame_delay == false {
	create_textbox(text_id);
	frame_delay = true;
}
else if !instance_exists(oTextbox) && frame_delay = true {
	frame_delay = false;	
}
