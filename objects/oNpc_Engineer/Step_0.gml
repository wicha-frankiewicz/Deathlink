/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();


if !instance_exists(oTextbox) && global.npc_engineer_fighting {
	instance_destroy(oPlayer_act2);
	room_goto(rAct_2_arena);	
}
