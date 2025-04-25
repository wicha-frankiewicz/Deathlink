
// Inherit the parent event
event_inherited();

text_id = "";

switch room {
	case rAct_3_genocide_room_2:
		text_id = "jump barrier genocide";
		break;
	
	case rAct_3_ignorance_room_2:
		text_id = "jump barrier ignorance";
		sprite_index = sJumpBarrier_Night; 
		break;
}

