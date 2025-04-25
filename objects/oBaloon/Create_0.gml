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

if global.ending == "genocide" || global.npc_helper_killed {
	text_id = "baloon popped";	
}
else {
	text_id = "baloon";	
}

if text_id == "baloon popped" {
	sprite_index = noone;
	mask_index = -1;
}

image_instance_xscale = image_xscale;
image_instance_yscale = image_yscale;




