// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_game_text(_text_id){
	switch (_text_id) {
		
		// --------------- ACT 2 --------------- //
		
		case "":
			break;
		//----- CRYING CHILD -----//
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
				
		// ----- HELPER NPC ----- //
				
		case "npc helper init":
			scr_text("Hello there traveller!", 1);
			
			scr_option("AAAAAAA", "npc helper next_op1");
				scr_option_shake(0, 1);
			scr_option("Hi!", "npc helper next_op2");
			break;
			
			case "npc helper next_op1":
				scr_text("I get that a lot... Yes I can talk!", 1);
				scr_text("And I can help you around here if you're lost!", 1);
				scr_text("Anyway, my names Pop Tart... Whats yours?", 1);
					scr_text_colour(17, 24, c_yellow, c_yellow, c_white, c_white);
					
				scr_option("...", "npc helper next_2_op1");
				scr_option("Your name is a food?", "npc helper next_2_op2");
				break;
				
			case "npc helper next_op2":
				scr_text("I can help you around here if you're lost!", 1);
				scr_text("My names Pop Tart... Whats yours?", 1);
					scr_text_colour(9, 16, c_yellow, c_yellow, c_white, c_white);
				
				scr_option("...", "npc helper next_2_op1");
				scr_option("Your name is a food", "npc helper next_2_op2");
				break;
				
			case "npc helper next_2_op1":
				if global.kills > 0 {
					scr_text("Don't be silly", 1);
					scr_text("I know what you've done");
						scr_text_colour(0, 100, c_red, c_red, c_red, c_red);
					scr_text("Murderer...");
						scr_text_colour(0, 50, c_red, c_red, c_red, c_red);
						scr_text_shake(0, 50, 2);
					oNpc_Helper.text_id = "npc helper hostile";
					global.npc_helper_hostile = true;

				}
				else {
					scr_text("I understand, you must be lost... Nice to meet you anyway", 1);
					oNpc_Helper.text_id = "npc helper";
					global.npc_helper_init = true;
				}
				break;
			case "npc helper next_2_op2":
				if global.kills > 0 {
					scr_text("Don't be silly", 1);
					scr_text("I know what you've done");
						scr_text_colour(0, 100, c_red, c_red, c_red, c_red);
					scr_text("Murderer...");
						scr_text_colour(0, 50, c_red, c_red, c_red, c_red);
						scr_text_shake(0, 50, 2);
					oNpc_Helper.text_id = "npc helper hostile";
					global.npc_helper_hostile = true;

				}
				else {
					scr_text("Your name's \"Your name is a food?\"?", 1);
						scr_text_colour(12, 33, c_yellow, c_yellow, c_white, c_white);
					scr_text("What a shit name... but fair enough", 1);
					oNpc_Helper.text_id = "npc helper";
					global.npc_helper_init = true;
				}
				break;
					
			case "npc helper hostile":
				scr_text("I don't talk to murderers...");
					scr_text_colour(0, 50, c_red, c_red, c_red, c_red);
					scr_text_shake(16, 50, 2);
					break;
					
			case "npc helper":
				var options = 0;
				if global.npc_helicopter_propellor_found && !global.npc_helicopter_quest_complete{
						scr_text("Hi! I see you found the propellor!", 1);
							scr_text_colour(24, 32, c_yellow, c_yellow, c_yellow, c_yellow);
						scr_text("How can I help?", 1);
				}
				else {
					scr_text("Hi! How can I help?", 1);
				}
				if global.kills > 0 {
					scr_option("got any tips?", "npc helper next_2");
					options++;
					scr_option("Nevermind", "npc helper next_2");
					options++;
					scr_option("pop", "npc helper kill");
							scr_option_colour(options, c_red);
							scr_option_shake(options, 1);
				}
				else {
					scr_option("got any tips?", "npc helper tips");
					options++;
					if global.npc_helicopter_mentioned_engineer {
							scr_option("Where is the engineer?", "npc helper - engineer");
							options++;
					}
					if global.npc_helicopter_propellor_found && !global.npc_helicopter_quest_complete {
						scr_option("pop", "npc helper kill");
							scr_option_colour(options, c_red);
							scr_option_shake(options, 1);
					}
					scr_option("nevermind", "npc helper finish");
				}
				break;
				
				
			case "npc helper tips":
				scr_text("nope!", 1)
				scr_text("Was that helpful?", 1);
				
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				scr_option("yes", "npc helper - thank you");
				break;
				
				
			case "npc helper - thank you":
				scr_text("Thank you!", 1);
				scr_text("Anything else?", 1);
				
				scr_option("Got any tips?", "npc helper tips");
				if global.npc_helicopter_mentioned_engineer {
						scr_option("Where is the engineer?", "npc helper - engineer");
				}
				scr_option("No thanks!", "npc helper finish");
				break;
				
			case "npc helper - engineer":
				scr_text("The engineer? Just head east from here!", 1);
					scr_text_colour(24, 27, c_yellow, c_yellow, c_yellow, c_yellow);
				scr_text("Be careful with the lasers though", 1);
				scr_text("Anything else", 1);
				
				scr_option("Got any tips?", "npc helper tips");
				if global.npc_helicopter_mentioned_engineer {
						scr_option("Where is the engineer?", "npc helper - engineer");
				}
				scr_option("No thanks!", "npc helper finish");
				break;
				
			case "npc helper finish":
				scr_text("No problem!", 1);
				break;
				
			case "npc helper kill":
				global.kills++;
				global.npc_helper_killed = true;
				if instance_exists(oTextbox) {
					instance_destroy(oTextbox);
					oNpc_Helper.text_id = "npc helper dead";
				}
				break;
				
			case "npc helper dead":
				scr_text("Its what is left of the balloon");
				scr_text(global.kill_feeling[global.kills]);
					scr_text_colour(0, 100, c_red, c_red, c_red, c_red);
				
				break;
			
				
		// ----- HELICOPTER NPC ----- //
				
		case "npc helicopter init":
			oNpc_Helicopter.text_id = "npc helicopter";
			global.npc_helicopter_init = true;
			
			scr_text("Um... Hi, please help me!", 1);
			scr_text("I'm supposed to fly like a helicopter, but I don't have my special propellor...", 1);
				scr_text_colour(59, 100, c_yellow, c_yellow, c_yellow, c_yellow);
			scr_text("Normally I would get past those annoying blue fucks by flying over them, but without my propellor I'm stuck here", 1);
				scr_text_float(46, 51);
			scr_option("Where can I find it?", "npc helicopter - engineer");
			scr_option("How is it 'Special'?", "npc helicopter - propellor info");
			scr_option("Ok sure!", "npc helicopter - thank");
			break;
			
			case "npc helicopter - thank":
				scr_text("Thanks bbg!", 1);
				scr_text("If you need any help, ask!", 1);
				scr_text("Not that I'll be able to do anything though", 1);
				break;
				
			case "npc helicopter - engineer":
				global.npc_helicopter_mentioned_engineer = true;
				scr_text("I don't know, but the engineer drugged me to sleep and stole my propellor", 1);
					scr_text_colour(22, 30, c_yellow, c_yellow, c_yellow, c_yellow);
				scr_text("Anything else?", 1);
				
				scr_option("Where can I find the propellor?", "npc helicopter - engineer");
				scr_option("How is the propellor 'Special'?", "npc helicopter - propellor info");
				scr_option("All Good!", "npc helicopter - good luck");
				break;
				
			case "npc helicopter - propellor info":
				scr_text("Well, I need it to live!", 1);
				scr_text("If it is destroyed, I will die instantly", 1);
				scr_text("Its also razor sharp, it will cut through aaaanything!", 1)
					scr_text_float(42, 60);
				scr_text("anything else?");
				
				scr_option("Where can I find the propellor?", "npc helicopter - engineer");
				scr_option("How is the propellor 'Special'?", "npc helicopter - propellor info");
				scr_option("All Good!", "npc helicopter - good luck");
				break;
				
			case "npc helicopter - good luck":
				scr_text("Good Luck!!!", 1);
				break;
				
			case "npc helicopter":
				scr_text("Hello again!", 1);
				scr_text("Any progress?", 1);
				
				scr_option("Where can I find the propellor?", "npc helicopter - engineer");
				scr_option("How is the propellor 'Special'?", "npc helicopter - propellor info");
				scr_option("All Good!", "npc helicopter - good luck");
				break;
				
			case "npc helicopter finish quest":
				scr_text("Hello again!", 1);
				scr_text("Any progress?", 1);
				
				scr_option("I have the propellor", "npc helicopter return propellor");
				break;
				
			case "npc helicopter return propellor":
				oNpc_Helicopter.text_id = "npc helicopter quest complete";
				global.npc_helicopter_quest_complete = true;
				global.npc_helicopter_propellor_found = false;
				
				scr_text("THANK YOU SO MUCH!", 1);
				scr_text("I really thought that I would die out here...", 1);
				scr_text("I don't know how to repay you...", 1);
				scr_text("If you are in desperate need for help I'll try my best to jump in!!", 1);
				break;
				
			case "npc helicopter quest complete":
				scr_text("Thank you again!", 1);
				scr_text("If you are in desperate need for help I'll try my best to jump in!!", 1);
				break;
				
			case "npc helicopter dead":
				scr_text("It's dead in a pool of acid... or is it blood?");
				scr_text(global.kill_feeling[global.kills]);
					scr_text_colour(0, 100, c_red, c_red, c_red, c_red);
				break;
				
				
		//----- ENGINEER -----//
		
		case "npc engineer init":
			scr_text("What the fuck", 1);
			scr_text("How did you get past that???", 1);
			scr_text("Oh I remember...", 1);
			scr_text("That laser only kills good-looking people", 1);
				scr_text_float(22, 33);
			scr_text("NYEHEHEHEHEHEE!!!!!!!!!!!", 1);
				scr_text_shake(0, 25, 2);
				
			scr_option("...", "npc engineer init next_op1");
			scr_option("Your laugh is really irritating", "npc engineer init next_op2");
			break;
			
			case "npc engineer init next_op1":
				oNpc_Engineer.text_id = "npc engineer init next"; //for cutscene synchronisation
				scr_text("Well that was fun to watch!", 1);
				scr_text("Guess I'll see you later... NOT!!!", 1);
				scr_text("NYEHEHEHEHEHEE!!!!!!!!!!!", 1);
					scr_text_shake(0, 25, 2);
				global.npc_engineer_init = true;
				break;
					
			case "npc engineer init next_op2":
				oNpc_Engineer.text_id = "npc engineer init next"; //for cutscene synchronisation
				scr_text("Shut the fuck up", 1);
				scr_text("My laugh is INCREDIBLE", 1);
				scr_text("NYEHEHEHEHEHEE!!!!!!!!!!!", 1);
					scr_text_shake(0, 25, 2);
				global.npc_engineer_init = true;
				break;
				
		case "npc engineer":
			scr_text("What do you want pipsqueak", 1);
			
			scr_option("...", "npc engineer get_lost");
			if global.npc_helicopter_mentioned_engineer {
				scr_option("Give the propellor back!", "npc engineer propellor");
			}
			else if global.npc_helicopter_init {
				scr_option("Have you seen a propellor?", "npc engineer propellor");
			}
			break;
		
		case "npc engineer get_lost":
			scr_text("THEN GET LOST", 1);
			scr_text_shake(0, 25, 2);
			scr_text("NYEHEHEHEHEHEE!!!!!!!!!!!", 1);
					scr_text_shake(0, 25, 2);
			break;
			
		case "npc engineer propellor":
			scr_text("The propellor you say?", 1);
				scr_text_colour(4, 12, c_yellow, c_yellow, c_yellow, c_yellow);
			scr_text("If you want it, you'll have to TAKE IT OFF ME", 1);
			
			scr_option("Bring it on!", "npc engineer fight");
			scr_option("Nevermind", "npc engineer back_out");
			break;
			
		case "npc engineer fight":
			scr_text("HAH!", 1);
			scr_text("You stand NO CHANCE agaisnt the Great Mighty Beastly Forbiddable Unhinged Vicious Unstoppable Terrifying Intimidating Maniacal Engineer!", 1);
			scr_text("And dont forget Humble!", 1);
			scr_text("wow that sure has a ring to it!", 1);
			scr_text("I'm gonna sign my notes off like that now!", 1);
			scr_text("NYEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHEHE!!!!!!!!!!!!!!!!!!!!!", 1);
					scr_text_shake(0, 150, 2);
			
			global.npc_engineer_fighting = true;
			break;
			
		case "npc engineer back_out":
				scr_text("HAH!", 1);
				scr_text("The intimidating maniacal engineer WINS AGAIN!", 1);
				scr_text("And he didn't have to lay a FINGER", 1);
				scr_text("i need to stop referring to myself in 3rd person...", 1);
				scr_text("anyways... GET LOST!", 1);
					scr_text_shake(11, 25, 2);
				scr_text("NYEHEHEHEHEHEE!!!!!!!!!!!", 1);
					scr_text_shake(0, 25, 2);
			break;
			
		case "npc engineer defeated":
			global.npc_helicopter_propellor_found = true;
			scr_text("I guess you defeated me...", 1);
			scr_text("I may be a twat, but I keep my promises... Heres the propellor", 1);
				scr_text_colour(53, 70, c_yellow, c_yellow, c_yellow, c_yellow);
			scr_text("You acquired the propellor");
				scr_text_colour(17, 30, c_yellow, c_yellow, c_yellow, c_yellow);
			scr_text("Now leave me alone", 1);
				scr_text_shake(0, 40, 1);
			
			scr_option("Thank you!", "npc engineer bye");
			scr_option("I'm not done with you", "npc engineer kill");
				scr_option_colour(1, c_red);
				scr_option_shake(1, 1);
			break;
			
		case "npc engineer bye":
			oNpc_Engineer.text_id = "npc engineer finished";
			scr_text("Whatever...", 1);
			break;
			
		case "npc engineer kill":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			var transition = instance_create_depth(0, 0, -999, oSceneTransition);
			transition.destination_room = rAct_2_arena;
			
		case "npc engineer dead":
			scr_text("It's not breathing");
			scr_text(global.kill_feeling[global.kills]);
				scr_text_colour(0, 100, c_red, c_red, c_red, c_red);
			break;
			
		case "npc engineer finished":
			scr_text("Leave me alone...", 1);
				scr_text_shake(0, 30, 1);
			break;
			
				
		//----- NOTES -----//
		
		case "note - act ii":
			scr_text("It's a note");
			scr_text("\"Welcome to Act II\"");
			scr_text("Whatever that means");
			break;
		
		case "note - blue fucks":
			scr_text("It's a note");
			scr_text("\"I hate these blue fucks... Don't touch them. Fly Over them if possible\"");
			break;
			
		case "note - room 6 - 1st note":
			scr_text("It's a note");
			scr_text("\"If you're wondering how to get past the doom destoying laser, YOU CAN'T\"");
			scr_text("\"NYEHEHEHEHEHEE!!!!!!!!!!!\"");
				scr_text_shake(1, 25, 2);
			scr_text("- the intimidating maniacal engineer");
			break;
			
		case "note - room 6 - 2nd note":
			scr_text("It's a note");
			scr_text("\"Oh... You got past the laser\"");
			scr_text("\"WELL... the INTIMIDATING MANIACAL ENGINEER HAS MORE TRICK UP HS SLEEVE\"");
			scr_text("\"NYEHEHEHEHEHEE!!!!!!!!!!!\"");
				scr_text_shake(1, 25, 2);
			scr_text("\"Did I just refer to myself in third person?\"");
			scr_text("\"Whatever\"");
			scr_text("\"Yours truly xx\"");
			scr_text("- the intimidating maniacal engineer");
			break;
			
		case "note - room 7 - 1st note": 
			scr_text("It's a note");
			scr_text("\"This one's clearly impossible\"");
				scr_text_float(11, 17);
			scr_text("\"NYEHEHEHEHEHEE!!!!!!!!!!!\"");
				scr_text_shake(1, 25, 2);
			scr_text("- the intimidating maniacal engineer");
			break;
			
		case "note - room 7 - 2nd note":
			scr_text("It's a note");
			scr_text("\"Bruh\"");
			scr_text("- the intimidating maniacal engineer");
			break;
			
		case "note - room 8":
			scr_text("It's a note");
			scr_text("\"ALL that effort just for a dead end...\"");
			scr_text("\"YOU'LL NEVER GET THORUGH NOW\"");
			scr_text("\"NYEHEHEHEHEHEE!!!!!!!!!!!\"");
				scr_text_shake(1, 25, 2);
			scr_text("- the intimidating maniacal engineer");
			break;
			
		case "note space":
			scr_text("It's a note");
			scr_text("\"Did you know you can press space to interact with things?\"");
			scr_text("The note was very helpful");
			break;
			
		case "note sprint":
			scr_text("It's a note");
			scr_text("\"You can also sprint, even in combat!!! You just need to\"");
			scr_text("The rest of the note is illegible");
			break;
			
		//--- PORTALS ---//
		
		case "portal activate":
			scr_text("Portal has been activated");
			oPortal.text_id = "portal";
			oPortal.sprite_index = sPortalActivated;
			switch (oPortal.dir) {
				case "east":
					global.east_portal_activated = true;
					break;
				case "west":
					global.west_portal_activated = true;
					break;
				case "north":
					global.north_portal_activated = true;
					break;
			}
			global.portals_activated++;
			break;
			
		case "portal":
			if global.portals_activated <= 1 {
				scr_text("There are no activated portals to travel to")	
			}
			else {
				scr_text("Where are you heading?");
				switch (oPortal.dir) {
					case "east":
						if global.north_portal_activated {
							scr_option("north portal", "portal head north");
						}
						if global.west_portal_activated {
							scr_option("west portal", "portal head west");
						}
						scr_option("nevermind", "portal cancel");
						break;
					case "west":
						if global.north_portal_activated {
							scr_option("north portal", "portal head north");
						}
						if global.east_portal_activated {
							scr_option("east portal", "portal head east");
						}
						scr_option("nevermind", "portal cancel");
						break;
					case "north":
						if global.east_portal_activated {
							scr_option("east portal", "portal head east");
						}
						if global.west_portal_activated {
							scr_option("west portal", "portal head west");
						}
						scr_option("nevermind", "portal cancel");
						break;
				}
				
			}
			break;
			
		case "portal head north":
			var transition = instance_create_depth(0, 0, -999, oSceneTransition);
			transition.destination_room = rAct_2_room_10;
			oPlayer_act2.x = 640;
			oPlayer_act2.y = 160;
			oPlayer_act2.sprite_index = noone;
			break;
				
		case "portal head west":
			var transition = instance_create_depth(0, 0, -999, oSceneTransition);
			transition.destination_room = rAct_2_room_5;
			oPlayer_act2.x = 360;
			oPlayer_act2.y = 160;
			oPlayer_act2.sprite_index = noone;
			break;
			
		case "portal head east":
			var transition = instance_create_depth(0, 0, -999, oSceneTransition);
			transition.destination_room = rAct_2_room_9;
			oPlayer_act2.x = 928;
			oPlayer_act2.y = 160;
			oPlayer_act2.sprite_index = noone;
			break;
			
		case "portal cancel":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);
			}
			break;
			
		// ----- ACID POOL ----- //
		case "acid pool":
			scr_text("Its a pool of acid");
			if global.npc_helicopter_propellor_found {
				scr_option("Release the propellor", "acid pool kill helicopter");
					scr_option_colour(0, c_red);
				scr_option("Do not", "acid pool back out");
			}
			break;
			
		case "acid pool kill helicopter":
			global.kills++;
			global.npc_helicopter_killed = true;
			global.npc_helicopter_propellor_found = false;
			scr_text("You hear faint screaming coming from the east");
			scr_text_colour(0, 100, c_red, c_red, c_red, c_red);
			break;
			
		case "acid pool back out":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			
		// ----- BED ----- //
		
		case "bed":
			scr_text("Go to bed?");
			
			scr_option("Yes", "bed confirm");
			scr_option("No", "bed exit");
			break;
		
		case "bed confirm":
			scr_text("Are you sure? Act II will end");
				scr_text_colour(0, 50, c_red, c_red, c_red, c_red);
				
			scr_option("Yes", "bed finish act II");
			scr_option("No", "bed exit");
			break;
			
		case "bed exit":
			if instance_exists(oTextbox) {
					instance_destroy(oTextbox);
			}
			
		case "bed finish act II":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);
			}
			var transition = instance_create_depth(0, 0, -999, oSceneTransition)
			transition.destination_room = rAct_3_init;
			break;
			
			
			
			
			
			
		// --------------- ACT 3 --------------- //
		
		// --- BED --- //
		
		case "hospital bed":
			scr_text("Go back to bed?");
			
			scr_option("Yes", "hospital bed confirm");
			scr_option("No", "hospital bed cancel");
			break;
			
		case "hospital bed cancel":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;
			
		case "hospital bed confirm":
			if global.ending == "ignorance is bliss" {
				scr_text("Are you sure? The game will end");
					scr_text_colour(0, 50, c_red, c_red, c_red, c_red);
					
				scr_option("Yes", "hospital bed sleep");
				scr_option("No", "hospital bed cancel");
			}
			else {
				scr_text("But you do not feel tired");
			}
			break;
			
		case "hospital bed sleep":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			var transition = instance_create_depth(0, 0, -999, oSceneTransition)
			transition.destination_room = rEnding;
			break;
			
		case "empty bed":
			scr_text("A bed");
			scr_text("It's empty");
			break;
			
		case "hospital bed engineer killed":
			scr_text("A bed");
			scr_text("Its bloody");
				scr_text_colour(0, 20, c_red, c_red, c_red, c_red);
			break;
		
		case "hospital bed helicopter killed":
			scr_text("A bed");
			scr_text("It has a green stain");
				scr_text_colour(0, 20, c_red, c_red, c_red, c_red);
			break;
			
		case "hospital bed sleeping":
			scr_text("zzzzzzzz");
			scr_text_float(0, 10);
			break;
			
			
		// --- JUMP BARRIER --- //
			
		case "jump barrier genocide":
			scr_text("It's a long way down...");
			scr_text("It's your turn");
				scr_text_colour(0, 20, c_red, c_red, c_red, c_red);
				
			scr_option("Jump", "jump barrier jump");
			scr_option("Don't jump", "jump barrier cancel");
			break;
		
		case "jump barrier jump":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			var transition = instance_create_depth(0, 0, -999, oSceneTransition)
			transition.destination_room = rEnding;
			break;
			
		case "jump barrier cancel":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;
			
		case "jump barrier ignorance":
			scr_text("A ledge");
			scr_text("They should probably put some railings here");
			scr_text("Someone might jump");
			break;
			
		case "jump barrier suicide":
			scr_text("It's a long way down...");
			
			scr_option("Jump", "jump barrier jump");
			scr_option("Do not", "jump barrier cancel");
			break;

		case "jump barrier hero":
			scr_text("It's a long way down...");
			
			scr_option("Jump", "jump barrier cutscene");
			scr_option("Do not", "jump barrier cancel");
			break;
			
			
		case "jump barrier cutscene":
			var barrier = instance_create_depth(oPlayer_act2.x, oPlayer_act2.y, 0, oCutsceneBarrier);
			barrier.cutscene_id = "cutscene hero ending";
		
			scr_text("WAAAAAAAAAAAAAAAAAAIT...", 1);
			scr_text_shake(0, 50, 2);
			
			scr_text("Please don't jump", 1);
			scr_text("You're a really good friend and", 1);
			scr_text("You're the reason I'm still alive", 1);
			scr_text("You really helped me...", 1);
			break;
			
		case "hero ending spawn helicopter":
			scr_text("He's right", 1);
			scr_text("You're a great person", 1);
			scr_text("We would all hate to see you go...", 1);
			break;
			
		case "hero ending spawn engineer":
			scr_text("I actually wouldn't mind at all...", 1);
			scr_text("...");
			scr_text("That was a joke...", 1);
			break;
			
		case "jump barrier freedom":
			scr_text("It's a ledge");
			break;
			
		case "jump barrier police":
			scr_text("The police are coming...");
			scr_text("What will you do?");
			
			scr_option("Wait for the police", "jump barrier hand in");
			scr_option("Take the easy way out", "jump barrier jump");
			break;
			
		case "jump barrier hand in":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			var transition = instance_create_depth(0, 0, -999, oSceneTransition)
			transition.destination_room = rEnding;
			break;
			
		
		// --- RADIO --- //
		
		case "radio genocide":
			scr_text("Turn on the radio?");
			
			scr_option("Yes", "radio genocide turn on");
			scr_option("No", "radio genocide cancel");
			break;
			
		case "radio genocide turn on":
			oRadio.text_id = "radio genocide on";
			global.radio_on = true;
			audio_play_sound(sndRadioStatic, 1, true, 0.5);
			scr_text("There doesnt seem to be any signal");
			break;
			
		case "radio genocide on":
			scr_text("turn the radio off?");
			
			scr_option("Yes", "radio genocide turn off");
			scr_option("No", "radio genocide cancel");
			break;
			
		case "radio genocide turn off":
			scr_text("It won't turn off");
				scr_text_colour(0, 20, c_red, c_red, c_red, c_red);
			break;
			
		case "radio ignorance":
			scr_text("Turn on the radio?");
			
			scr_option("Yes", "radio ignorance turn on");
			scr_option("No", "radio cancel");
			break;
			
		case "radio ignorance turn on":
			scr_text("Everyone is sleeping... maybe not");
			break;
			
		case "radio suicide":
			scr_text("Turn on the radio?");
			
			scr_option("Yes", "radio suicide turn on");
			scr_option("No", "radio cancel");
			break;
			
		case "radio suicide turn on":
			oRadio.text_id = "radio suicide on";
			global.radio_on = true;
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);
			scr_text("Breaking News: ");
			scr_text("You are fucking worthless");
				scr_text_colour(0, 40, c_red, c_red, c_red, c_red);
			scr_text("No one loves you ");
				scr_text_colour(0, 40, c_red, c_red, c_red, c_red);
			break;
			
		case "radio suicide on":
			scr_text("You are fucking worthless");
				scr_text_colour(0, 40, c_red, c_red, c_red, c_red);
			scr_text("No one loves you ");
				scr_text_colour(0, 40, c_red, c_red, c_red, c_red);
			break;
			
		case "radio hero":
			scr_text("Turn on the radio?");
			
			scr_option("Yes", "radio hero turn on");
			scr_option("No", "radio cancel");
			break;
			
		case "radio hero turn on":
			oRadio.text_id = "radio hero on";
			global.radio_on = true;
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);
			scr_text("Welcome to todays news!");
			scr_text("Its a lovely day today, with sunshine around the whole country");
			scr_text("Its set to be sunny for the next week and a half, so get your sunscreen out, and head to the beach!");
			break;
			
		case "radio hero on":
			scr_text("Turn off the radio");
			
			scr_option("Yes", "radio hero turn off");
			scr_option("No", "radio cancel");
			break;
			
		case "radio hero turn off":
			oRadio.text_id = "radio hero";
			global.radio_on = false;
			audio_stop_sound(sndRadioSpeaking);
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;
			
		case "radio freedom":
			scr_text("Turn on the radio?");
			
			scr_option("Yes", "radio freedom turn on");
			scr_option("No", "radio cancel");
			break;
			
		case "radio freedom turn on":
			oRadio.text_id = "radio freedom on";
			global.radio_on = true;
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);
			scr_text("Breaking news");
			scr_text("A horrible tragedy has happened at the local hospital");
			if global.npc_engineer_killed {
				scr_text("An engineer has been killed in the hospital");
			}
			if global.npc_1_killed {
				scr_text("A child was found to have comitted suicide on the same night");
			}
			if global.npc_helper_killed {
				scr_text("And worst of all, a balloon was popped on that night...");
				scr_text("That baloon had a wife and kids...");
			}
			scr_text("The individual thought to be responsible is you");
				scr_text_colour(44, 50, c_red, c_red, c_red, c_red);
				scr_text_shake(44, 50, 3);
			scr_text("The police are coming");
				scr_text_colour(0, 30, c_red, c_red, c_red, c_red);
			break;
			
		case "radio freedom on":
			scr_text("Turn off the radio?");
			
			scr_option("Yes", "radio freedom turn off");
			scr_option("No", "radio cancel");
			break;
			
		case "radio freedom turn off":
			oRadio.text_id = "radio freedom";
			global.radio_on = false;
			audio_stop_sound(sndRadioSpeaking);
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;	
			
		case "radio police":
			scr_text("Turn on the radio?");
			
			scr_option("Yes", "radio police turn on");
			scr_option("No", "radio cancel");
			break;
			
		case "radio police turn on":
			oRadio.text_id = "radio police on";
			global.radio_on = true;
			audio_play_sound(sndRadioSpeaking, 1, true, 0.5);
			scr_text("Breaking news");
			scr_text("A horrible tragedy has happened at the local hospital");
			if global.npc_engineer_killed {
				scr_text("An engineer has been killed in the hospital");
			}
			if global.npc_helicopter_killed {
				scr_text("A sentient helicopter was found dead at the hospital, submerged in a mysterious green liquid");
			}
			if global.npc_1_killed {
				scr_text("A child was found to have comitted suicide last night");
			}
			if global.npc_helper_killed {
				scr_text("And worst of all, a balloon was popped on that night...");
				scr_text("That baloon had a wife and kids...");
			}
			scr_text("The individual thought to be responsible is you");
				scr_text_colour(44, 50, c_red, c_red, c_red, c_red);
				scr_text_shake(44, 50, 3);
			scr_text("The police are coming");
				scr_text_colour(0, 30, c_red, c_red, c_red, c_red);
			break;
			
		case "radio police on":
			scr_text("Turn off the radio?");
			
			scr_option("Yes", "radio police turn off");
			scr_option("No", "radio cancel");
			break;
			
		case "radio police turn off":
			oRadio.text_id = "radio police";
			global.radio_on = false;
			audio_stop_sound(sndRadioSpeaking);
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;	
			
			
		case "radio cancel":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;
			
		
			
		// --- SUICIDE NOTE --- //
		
		case "suicide note":
			global.suicide_note_read = true;
			oSuicideNote.text_id = "suicide note read";
			if global.ending == "genocide" {
				scr_text("It's a note");
				scr_text("\"If you're reading this, I'm probably dead...\"");
				scr_text("\"I've been struggling a lot for a long time and\"");
				scr_text("You stopped reading from boredom");
			}
			else {
				scr_text("It's a note");
				scr_text("\"If you're reading this, I'm probably dead...\"");
				scr_text("\"I've been struggling a lot for a long time and\"");
				scr_text("\"No one seems to care\"");
				scr_text("\"Even my best friend told me my life was worthless...\"");
				scr_text("You don't want to read the note anymore");
			}
			break;
			
		case "suicide note neglected":
			scr_text("It's a note");
			scr_text("\"If you're reading this, I'm probably dead...\"");
			scr_text("\"I've been struggling a lot for a long time and\"");
			scr_text("\"No one seems to care\"");
			scr_text("\"I was crying in the middle of a room and my best friend just walked past me\"");
			scr_text("\"He didn't ask if I was ok, he didn't even look me in the eye\"");
			scr_text("You don't want to read the note anymore");
			break;
			
		case "suicide note read":
			if global.ending == "genocide" {
				scr_text("You are too bored to conitnue reading");	
			}
			else {
				scr_text("There is nothing here");	
			}
			break;
			
		case "suicide note too dark to read":
			scr_text("It's a note");
			scr_text("It's too dark to see what it says");
			break;
			
			
		// --- BALOON --- //
		
		case "baloon":
			scr_text("It's a baloon");
			break;
			
		case "baloon popped":
			if global.ending == "hero" {
				scr_text("A baloon");
				scr_text("Despite saving everyone, you still popped the baloon");
				scr_text("You sick fuck");
					scr_text_colour(0, 20, c_red, c_red, c_red, c_red);
			}
			else {
				scr_text("A baloon");
				scr_text("It's popped");
			}
			break;
			
		// --- CRYING CHILD --- //
		case "npc crying child":
			scr_text("Thank you for saving me!", 1);
			scr_text("You're a good friend", 1);
			break;
			
		// --- ENGINEER --- //
		case "npc engineer hero":
			scr_text("Hi...", 1);
			scr_text("I'm still salty about that fight", 1);
			scr_text("But I'm sorry", 1);
			break;
			
		case "npc engineer freedom":
			scr_text("Looks like the cops are after you", 1);
			scr_text("You're COOKED", 1);
			break;
			
		// --- HELICOPTER --- //
		case "npc helicopter hero":
			scr_text("Thanks again for the help bbg", 1);
			break;
			
		case "npc helicopter freedom":
			scr_text("Looks like you need some help", 1);
			scr_text("Hop on! I do owe you after all...", 1);
			
			scr_option("Hop on", "freedom ending cutscene");
			scr_option("Not yet", "npc helicopter cancel");
			break;
			
		case "npc helicopter cancel":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);	
			}
			break;
			
		case "freedom ending cutscene":
			if instance_exists(oTextbox) {
					instance_destroy(oTextbox);	
			}
			var barrier_freedom = instance_create_depth(oPlayer_act2.x, oPlayer_act2.y, 0, oCutsceneBarrier);
			barrier_freedom.cutscene_id = "cutscene freedom ending";
			break;
			
		case "npc helicopter police":
			scr_text("Looks like you're in hot water...", 1);
			scr_text("I would help you evade the cops, but I can't move without my propellor", 1);
			break;
			
			
			
			
			
		// ---------- CREDITS ---------- //
		
		case "npc engineer credits":
			scr_text("Bet you didn't expect to see MEEE here", 1);
			scr_text("uh... if you haven't played the game yet though you should probably do that to avoid spoilers", 1);
			scr_text("Either way you can ask me about the game!!!", 1);
			
			scr_option("Who made the game?", "credits game author");
			scr_option("Who made the art?", "credits art");
			scr_option("Who made the sound effects?", "credits sfx");
			scr_option("Did you use any tutorials?", "credits tutorials");
			scr_option("Bye!", "credits exit");
			break;
			
		case "npc engineer credits anything else":
			scr_text("Anything else you want to know?", 1);
			
			scr_option("Who made the game?", "credits game author");
			scr_option("Who made the art?", "credits art");
			scr_option("Who made the sound effects?", "credits sfx");
			scr_option("Did you use any tutorials?", "credits tutorials");
			scr_option("Bye!", "credits exit");
			break;
			
		case "credits exit":
			if instance_exists(oTextbox) {
				instance_destroy(oTextbox);
			}
			var transition = instance_create_depth(0, 0, -999, oSceneTransition);
			transition.destination_room = rTitlescreen;
			break;
			
		case "credits game author":
			scr_text("I MADE THE GAME!!! OBVIOUSLY", 1);
				scr_text_shake(0, 100, 2);
			
			scr_option("...", "npc engineer credits anything else");
			scr_option("What about Marek?", "npc engineer take credit");
			break;
			
		case "npc engineer take credit":
			scr_text("Who the fuck is that guy?", 1);
			scr_text("I MADE THE GAME", 1);
				scr_text_shake(0, 100, 2);
			scr_text("And any prizes this game gets are legally MINE!", 1);
				scr_text_shake(41, 50, 2);
			
			scr_option("agreed", "npc engineer credits anything else");
			break;
			
		case "credits art":
			scr_text("The art?", 1);
			scr_text("Marek made that, I take no credit for it", 1);
			scr_text("Thats why its so shit xx", 1);
			
			scr_option("agreed", "npc engineer credits anything else");
			break;
			
		case "credits sfx":
			scr_text("Ahh the sound effcts", 1);
			scr_text("Erm...", 1);
			scr_text("I kindly pointed a gun at some AI models to generate some sound effects", 1);
				scr_text_float(2, 7);
			scr_text("The sound files behind my voice is made by AI", 1);
			scr_text("And all the radio sounds too!", 1);
			scr_text("Not everything is AI tho", 1);
			scr_text("The rest of them are samples from the internet", 1);
			scr_text("Marek is a lazy fuck and didnt make me any sound effects himself", 1);
			
			scr_option("agreed", "npc engineer credits anything else");
			break;
			
		case "credits tutorials":
			scr_text("Me?", 1);
			scr_text("TUTORIALS???", 1);
				scr_text_shake(0, 20, 5);
			scr_text("Only a dumb shit would need those...", 1);
			scr_text("Marek used some... NOT ME THOUGH", 1);
				scr_text_shake(18, 50, 3);
			scr_text("He told me that apparently Peyton Burnham makes some pretty goated tutorals for GameMaker", 1);
			scr_text("NOT THAT I WOULD KNOW", 1);
				scr_text_shake(0, 50, 3);
			
			scr_option("...", "npc engineer credits anything else");
			break;
			
			
		
			
		
	}
}