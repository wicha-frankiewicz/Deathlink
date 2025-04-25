
// Inherit the parent event
event_inherited();

text_id = "";

if global.kills == 4 || global.npc_engineer_killed {
	sprite_index = sHospitalBed_Engineer_Killed;
	text_id = "hospital bed engineer killed";
}

