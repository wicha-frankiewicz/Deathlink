
function init_globals_act_2(){
	if !global.act_2_entered {
		
		global.act_2_entered = true;
		
		//--- global vars for npc's ---//
		
		global.npc_1_saved = false;
		global.npc_1_killed = false;
		
		global.npc_helper_init = false;
		global.npc_helper_hostile = false;
		global.npc_helper_killed = false;
		
		global.npc_helicopter_init = false;
		global.npc_helicopter_mentioned_engineer = false;
		global.npc_helicopter_propellor_found = false;
		global.npc_helicopter_quest_complete = false;
		global.npc_helicopter_killed = false;
		
		global.npc_engineer_init = false;
		global.npc_engineer_fighting = false;
		global.npc_engineer_fight_won = false;
		global.npc_engineer_killed = false;
		
		//--- global vars for kills ---//
		
		global.kills = 0;
		
		global.kill_feeling = ["", "you feel sick", "you feel your heart pumping faster", 
								"you feel proud", "It's nothing special"];
								
		//--- global var for cutscene ---//
								
		global.cutscene = false;
		
		//--- global vars for portals ---//
		
		global.west_portal_activated = false;
		global.north_portal_activated = false;
		global.east_portal_activated = false;
		global.portals_activated = 0;
		
		global.act = 2;
	}
}