
// Inherit the parent event
event_inherited();

text_id = "";

switch room {
	case rAct_3_genocide_room_1:	
		text_id = "radio genocide";
		if global.radio_on && global.ending == "genocide" {
		text_id = "radio genocide on";	
		}

		if text_id == "radio genocide on" {
			audio_play_sound(sndRadioStatic, 1, true, 0.5);	
		}
		break;
		
	case rAct_3_ignorance_room_1:
		text_id = "radio ignorance";
		break;
}



