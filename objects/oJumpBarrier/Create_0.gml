
// Inherit the parent event
event_inherited();

depth = 10;

text_id = "";

switch room {
	case rAct_3_genocide_room_2:
		text_id = "jump barrier genocide";
		break;
	
	case rAct_3_ignorance_room_2:
		text_id = "jump barrier ignorance";
		sprite_index = sJumpBarrier_Night; 
		break;
		
	case rAct_3_suicide_room_2:
		text_id = "jump barrier suicide";
		sprite_index = sJumpBarrier_Night; 
		break;
		
	case rAct_3_hero_room_2:
		text_id = "jump barrier hero";
		break;
		
	case rAct_3_freedom_room_2:
		text_id = "jump barrier freedom";
		break;
		
	case rAct_3_police_room_2:
		text_id = "jump barrier police";
		break;
}


