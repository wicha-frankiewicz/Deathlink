
// Inherit the parent event
event_inherited();

text_id = "";

if global.ending == "suicide" && global.npc_1_saved {
	sprite_index = sHospitalBed_Crying_Child_Sleeping;
	text_id = "hospital bed sleeping";
}
else {
	sprite_index = sHospitalBed;
	text_id = "empty bed";
}
