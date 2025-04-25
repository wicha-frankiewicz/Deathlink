/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

sprite_index = noone;

if global.ending == "genocide" || global.npc_1_killed {
	text_id = "suicide note";	
}
else if global.ending == "ignorance is bliss" || global.ending == "suicide" {
	text_id = "suicide note too dark to read";	
}
else {
	instance_destroy();	
}

if global.suicide_note_read {
	text_id = "suicide note read";	
}





