// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_game_text(_text_id){
	switch (_text_id) {
		case "":
			break;
		//all interactions with crying child
		case "npc 1":
			scr_text("...");
			scr_text("I've been struggling a lot latelty", 1);
			scr_text("I don't know whats wrong with me...", 1);
				scr_text_shake(19, 23, 1.5);
			scr_option("Hey don't worry about it", "npc 1 - save");
			scr_option("You serve no purpose", "npc 1 - encourage");
				scr_option_colour(1, c_red);
			break;
			case "npc 1 - save":
				scr_text("You're right...", 1);
				scr_text("Thank you!", 1);
				oNpc_1.text_id = "npc 1 saved";
				global.npc_1_saved = true;
				break;
			case "npc 1 - encourage":
				scr_text("Huh?", 1);
				scr_option("...", "npc 1 - spare");
				scr_option("Just do it!!!", "npc 1 - kill");
					scr_option_colour(1, c_red);
					scr_option_shake(1, 5);
				break;
				case "npc 1 - spare":
					scr_text("Must have been the wind", 1);
					break;
				case "npc 1 - kill":
					scr_text("...");
					oNpc_1.text_id = "npc 1 killed";
					global.npc_1_killed = true;
					global.kills++;
					break;
			case "npc 1 saved":
				scr_text("Thank You!", 1);
				break;
			case "npc 1 killed":
				scr_text("...");
				break;
			case "npc 1 dead": 
				scr_text("A pool of blood");
				scr_text(global.kill_feeling[global.kills]);
					scr_text_colour(0, 30, c_red, c_red, c_red, c_red);
				break;
	}
}