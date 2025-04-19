// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function init_globals_act_2(){
	if !global.act_2_entered {
		
		global.act_2_entered = true;
		
		global.npc_1_saved = false;
		global.npc_1_killed = false;
		
		global.kills = 0;
		
		global.kill_feeling = ["", "you feel sick", "you feel your heart pumping faster", 
								"you feel ecstacy", "you feel proud", "It's nothing special"];
	}
}