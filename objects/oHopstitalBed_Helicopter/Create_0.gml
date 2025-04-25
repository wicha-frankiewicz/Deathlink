
// Inherit the parent event
event_inherited();

text_id = "hospital bed";

if global.ending == "genocide" || global.npc_helicopter_killed {
	sprite_index = sHospitalBed_Helicopter_Killed;
	text_id = "hospital bed helicopter killed";
}
else if global.ending == "ignorance is bliss" || global.ending == "suicide" {
	sprite_index = sHospitalBed_Helicopter_Sleeping;
	text_id = "hospital bed sleeping";
}

