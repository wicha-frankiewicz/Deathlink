/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

//sprite speaking
//show_debug_message(oPlayer_act2.interacting_with);
//show_debug_message(text_id);
if instance_exists(oTextbox) && (oPlayer_act2.interacting_with == "npc helicopter" || oPlayer_act2.interacting_with == "npc helicopter init" || oPlayer_act2.interacting_with == "npc helicopter quest complete" || oPlayer_act2.interacting_with == "npc helicopter finish quest"){
	if oTextbox.draw_char != string_length(oTextbox.text[oTextbox.page]) {
		if !global.npc_helicopter_quest_complete {
			sprite_index = sNpcHelicopter_Speaking;
		}
		else {
			sprite_index = sNpcHelicopter_Propellor_Speaking;
		}
	}
	else {
		if !global.npc_helicopter_quest_complete {
			sprite_index = sNpcHelicopter;
		}
		else {
			sprite_index = sNpcHelicopter_Propellor;
		}
	}
}
else {
	if !global.npc_helicopter_quest_complete {
			sprite_index = sNpcHelicopter;
		}
		else {
			sprite_index = sNpcHelicopter_Propellor;
		}
}

//flipping the sprite to face the player

if oPlayer_act2.x < bbox_left && image_xscale = instance_image_xscale{
	image_xscale = -instance_image_xscale;
}
else if oPlayer_act2.x > bbox_right && image_xscale = -instance_image_xscale {
	image_xscale = instance_image_xscale;	
}
