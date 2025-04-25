

init_globals_act_3();

if instance_exists(oPlayer_act2) {
	instance_destroy(oPlayer_act2);	
}

if global.kills == 4 {
	global.ending = "genocide";	
}
else if global.act_1_deathless {
	global.ending = "ignorance is bliss";
}
else if global.kills == 0 && !global.npc_1_saved && !global.npc_helicopter_quest_complete {
	//did nothing and went straight to bed
	global.ending = "suicide";
}
else if global.kills == 0 && global.npc_1_saved && global.npc_helicopter_quest_complete {
	global.ending = "hero";
}
else if global.kills == 1 && global.npc_helper_killed && global.npc_1_saved && global.npc_helicopter_quest_complete{
	global.ending = "hero"; //same as her ending but the balloon is popped
}
else if global.kills > 0 && global.npc_helicopter_quest_complete{
	global.ending = "freedom";	
}
else {
	//killed at least 1 person and propellor quest not done
	
	//you can either "turn yourself in" or kill yourself
	
	global.ending = "police";	
}

show_debug_message(global.ending);

switch (global.ending) {
	case "genocide":
		room_goto(rAct_3_genocide_room_1);
		break;
	case "ignorance is bliss":
		room_goto(rAct_3_ignorance_room_1);
		break;
	case "suicide":
		room_goto(rAct_3_suicide_room_1);
		break;
	case "hero":
		room_goto(rAct_3_hero_room_1);
		break;
	case "freedom":
		room_goto(rAct_3_freedom_room_1);
		break;
	case "police":
		room_goto(rAct_3_police_room_1);
		break;
}

