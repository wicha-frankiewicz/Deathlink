/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();


sprite_index = sNpcEngineer;
image_index = 0;
animation_frame = 0;

instance_image_xscale = image_xscale;
instance_image_yscale = image_yscale;

cutscene = false;

if room != rAct_3_hero_room_1  && room != rAct_3_hero_room_2 {
	if !global.npc_engineer_init {
		text_id = "npc engineer init"
	}
	else if global.npc_engineer_fight_won && !global.npc_engineer_killed && !global.npc_helicopter_propellor_found{
		text_id = "npc engineer defeated";	
	}
	else if global.npc_helicopter_propellor_found && !global.npc_engineer_killed {
		text_id = "npc engineer finished";
	}
	else if global.npc_engineer_killed {
		text_id = "npc engineer dead";	
	}
	else {
		text_id = "npc engineer";
	}

	if text_id == "npx engineer dead" {
		sprite_index = noone;	
	}
}

