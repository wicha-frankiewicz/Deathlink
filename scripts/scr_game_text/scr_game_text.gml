// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_game_text(_text_id){
	switch (_text_id) {
		case "":
			break;
		case "npc 1":
			scr_text("...");
			scr_text("I've been struggling a lot latelty");
			scr_text("I don't know whats wrong with me...");
				scr_text_shake(19, 23, 1.5);
			scr_option("Hey don't worry about it", "npc 1 - save");
			scr_option("You serve no purpose", "npc 1 - encourage");
				scr_option_colour(1, c_red);
			break;
			case "npc 1 - save":
				scr_text("You're right...");
				scr_text("Thank you!");
				break;
			case "npc 1 - encourage":
				scr_text("Huh?");
				scr_option("...", "npc 1 - save_2");
				scr_option("Just do it!!!", "npc 1 - kill");
					scr_option_colour(1, c_red);
					scr_option_shake(1, 5);
				break;
				case "npc 1 - save_2":
					scr_text("Must have been the wind");
					break;
				case "npc 1 - kill":
					scr_text(".....ok");
					break;
	}
}