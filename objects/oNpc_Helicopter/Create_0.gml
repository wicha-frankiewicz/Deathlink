/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

instance_image_xscale = image_xscale; // because the sprite is stretched in the editor

sprite_index = sNpcHelicopter;
animation_frame = 0;

if room != rAct_3_hero_room_1 && room != rAct_3_hero_room_2 {

	if global.npc_helicopter_killed {
		text_id = "npc helicopter dead";
	}
	else if global.npc_helicopter_propellor_found && !global.npc_helicopter_quest_complete {
		text_id = "npc helicopter finish quest";	
	}
	else if global.npc_helicopter_quest_complete {
		text_id = "npc helicopter quest complete";	
	}
	else if global.npc_helicopter_init {
		text_id = "npc helicopter";
	}
	else {
		text_id = "npc helicopter init";
	}
}
else {
	if global.npc_helicopter_killed {
		instance_destroy();	
	}
}




