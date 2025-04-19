/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

sprite_index = sNpcHelper;
base_image_index = 4;
animation_frame = 0;
image_index_offset = 0;

move_type = 2;
sin_amplitude = 8;
sin_period_frames = 60;

if global.npc_helper_hostile {
	text_id = "npc helper hostile";	
}
else if !global.npc_helper_init {
	text_id = "npc helper init";
}
else {
	text_id = "npc helper";
}




