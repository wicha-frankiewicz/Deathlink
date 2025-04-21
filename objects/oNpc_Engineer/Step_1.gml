/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

if move_x > 0
{
	image_xscale = -instance_image_xscale;
}
else
{
	image_xscale = instance_image_xscale	
}

if text_id == "npc engineer" && oPlayer_act2.x > bbox_right && image_xscale = instance_image_xscale {
	image_xscale = -instance_image_xscale;
}
else if text_id == "npc engineer" && oPlayer_act2.x < bbox_left && image_xscale = -instance_image_xscale {
	image_xscale = instance_image_xscale;	
}

if instance_exists(oTextbox) {
	if text_id == "npc engineer" && oTextbox.text[oTextbox.page] == "NYEHEHEHEHEHEE!!!!!!!!!!!"
	{
		sprite_index = sNpcEngineer_Manic;
	}
	else if text_id == "npc engineer" && oTextbox.text[oTextbox.page] == "NYEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHE!!!!!!!!!!!!!!!!!!!!!"
	{
		sprite_index = sNpcEngineer_Manic;
	}
	else if text_id == "npc engineer" {
		sprite_index = sNpcEngineer;
	}
}
else {
	sprite_index = sNpcEngineer;
}

