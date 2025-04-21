/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

sprite_index = sNpcEngineer;
image_index = 0;
animation_frame = 0;

instance_image_xscale = image_xscale;

cutscene = false;

if !global.npc_engineer_init {
	text_id = "npc engineer init"
}
else {
	text_id = "npc engineer"
}

