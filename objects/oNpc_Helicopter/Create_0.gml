/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

instance_image_xscale = image_xscale; // because the sprite is stretched in the editor

sprite_index = sNpcHelicopter;
animation_frame = 0;

if global.npc_helicopter_init {
	text_id = "npc helicopter";
}
else {
	text_id = "npc helicopter init";
}




