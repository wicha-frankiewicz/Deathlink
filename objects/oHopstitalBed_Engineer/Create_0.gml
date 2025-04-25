
// Inherit the parent event
event_inherited();

text_id = "";

if global.ending == "genocide" || global.npc_engineer_killed {
	sprite_index = sHospitalBed_Engineer_Killed;
	text_id = "hospital bed engineer killed";
}
else if global.ending == "ignorance is bliss" || global.ending == "suicide" {
	sprite_index = sHospitalBed_Engineer_Sleeping;
	text_id = "hospital bed sleeping";
}
