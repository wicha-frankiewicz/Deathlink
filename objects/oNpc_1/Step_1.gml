var _s = id;

if oPlayer_act2.spaceKeyPressed && distance_to_object(oPlayer_act2) < 50 && !instance_exists(oTextbox){
	create_textbox(text_id);
}