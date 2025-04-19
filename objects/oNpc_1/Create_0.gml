/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

sprite_index = sNpcCryingChild;
image_index = 0;
animation_frame = 0;
animation_pause_timer = 0;
animation_pause_frames = 90;
animation_paused = false;

if global.npc_1_saved {
	text_id = "npc 1 saved";	
}
else if global.npc_1_killed {
	text_id = "npc 1 dead";	
}
else {
	text_id = "npc 1";	
}

if text_id = "npc 1 dead" {
	sprite_index = noone;
}

