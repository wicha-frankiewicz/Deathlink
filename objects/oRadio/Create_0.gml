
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
		
	case rAct_3_suicide_room_1:
		if global.radio_on && global.ending == "suicide" {
	 		text_id = "radio suicide on";
		}
		else {
			text_id = "radio suicide";
		}
		
		if text_id == "radio suicide on" {
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);	
		}
		break;
		
	case rAct_3_hero_room_1:
		if global.radio_on && global.ending == "hero" {
	 		text_id = "radio hero on";
		}
		else {
			text_id = "radio hero";
		}
		
		if text_id == "radio hero on" {
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);	
		}
		break;
		
	case rAct_3_freedom_room_1:
		if global.radio_on && global.ending == "freedom" {
	 		text_id = "radio freedom on";
		}
		else {
			text_id = "radio freedom";
		}
		
		if text_id == "radio freedom on" {
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);	
		}
		break;
		
	case rAct_3_police_room_1:
		if global.radio_on && global.ending == "police" {
	 		text_id = "radio police on";
		}
		else {
			text_id = "radio police";
		}
		
		if text_id == "radio police on" {
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);	
		}
		break;
	
}



