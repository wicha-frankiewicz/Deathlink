
// Inherit the parent event
event_inherited();

text_id = "hospital bed";

if global.kills == 4 || global.npc_helicopter_killed {
	sprite_index = sHospitalBed_Helicopter_Killed;
	text_id = "hospital bed helicopter killed";
}

