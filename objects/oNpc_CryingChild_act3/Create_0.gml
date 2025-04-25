/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

sprite_index = sNpcCryingChild_Act3;

if global.npc_1_saved {
	text_id = "npc crying child";	
}
else {
	instance_destroy();
}

