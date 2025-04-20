
function init_globals_act_2(){
	if !global.act_2_entered {
		
		global.act_2_entered = true;
		
		global.npc_1_saved = false;
		global.npc_1_killed = false;
		
		global.npc_helper_init = false;
		global.npc_helper_hostile = false;
		
		global.npc_helicopter_init = false;
		
		global.kills = 0;
		
		global.kill_feeling = ["", "you feel sick", "you feel your heart pumping faster", 
								"you feel ecstacy", "you feel proud", "It's nothing special"];
	}
}