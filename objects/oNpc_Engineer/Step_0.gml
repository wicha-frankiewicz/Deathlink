/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();


if !instance_exists(oTextbox) && global.npc_engineer_fighting && !instance_exists(oSceneTransition){
	var transition = instance_create_depth(0, 0, -999, oSceneTransition);
	transition.destination_room = rAct_2_arena;
}
