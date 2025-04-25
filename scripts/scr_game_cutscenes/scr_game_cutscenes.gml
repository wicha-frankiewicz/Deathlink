
function scr_game_cutscenes(cutscene_id, barrier_instance){
	switch(cutscene_id){
		case "cutscene engineer init":
			global.cutscene = true;
			oPlayer_act2.interacting_with = oNpc_Engineer.text_id;
			if barrier_instance.cutscene_frames == 0 {
				oNpc_Engineer.sprite_index = sNpcEngineer_Walking
				scr_move_object(-5, 0, 90, oNpc_Engineer);
			}
			if barrier_instance.cutscene_frames == 90 {
				oNpc_Engineer.sprite_index = sNpcEngineer
				oPlayer_act2.interacting_with = oNpc_Engineer.text_id;
				create_textbox(oNpc_Engineer.text_id);
			}
			
			if instance_exists(oTextbox) {
				if oNpc_Engineer.text_id == "npc engineer init" && oTextbox.page == 4 { 
					oNpc_Engineer.sprite_index = sNpcEngineer_Manic;
				}
				else if oNpc_Engineer.text_id == "npc engineer init next" && oTextbox.page == 0 {
					oNpc_Engineer.sprite_index = sNpcEngineer;
				}
				else if oNpc_Engineer.text_id == "npc engineer init next" && oTextbox.page == 2 {
					barrier_instance.cutscene_id = "cutscene engineer init finish";
					barrier_instance.cutscene_frames = 0;
					break;
				}
			}
			
			barrier_instance.cutscene_frames++;
			break;
			
		case "cutscene engineer init finish":
			
			if barrier_instance.cutscene_frames == 0 {
					oNpc_Engineer.sprite_index = sNpcEngineer_Manic_Walking
					scr_move_object(10, 0, 90, oNpc_Engineer);
					
				}
			global.cutscene = false;
			break;
			
			
			
		case "cutscene hero ending":
			global.cutscene = true;
			if barrier_instance.cutscene_frames == 0 {
				oNpc_CryingChild_act3.sprite_index = sNpcCryingChild_Act3_Walking;
				scr_move_object(10, 0, 25, oNpc_CryingChild_act3);
			}

			if barrier_instance.cutscene_frames == 25 {
				scr_move_object(10, (oPlayer_act2.y - oNpc_CryingChild_act3.y)/50, 50, oNpc_CryingChild_act3);
			}
			
			if barrier_instance.cutscene_frames == 75 {
				oNpc_CryingChild_act3.sprite_index = sNpcCryingChild_Act3;
				global.cutscene = false;
				
				var barrier = instance_create_depth(oPlayer_act2.x, oPlayer_act2.y, 0, oCutsceneBarrier);
				barrier.cutscene_id = "cutscene hero ending spawn helicopter";
				instance_destroy(barrier_instance);
			}
			barrier_instance.cutscene_frames++;
			break;
			
		case "cutscene hero ending spawn helicopter":
			if instance_exists(oTextbox) && barrier_instance.cutscene_frames == 0 {
				break;
			}
			else {
				
				if barrier_instance.cutscene_frames == 0 {
					global.cutscene = true;
					scr_move_object(10, 0, 25, oNpc_Helicopter);
				}
				
				if barrier_instance.cutscene_frames == 25 {
					scr_move_object(10, (oPlayer_act2.y - oNpc_Helicopter.y)/45, 45, oNpc_Helicopter);
				}
				
				if barrier_instance.cutscene_frames == 75 {
					oPlayer_act2.interacting_with = "npc helicopter hero ending";
					create_textbox("hero ending spawn helicopter");
					
					global.cutscene = false;
				
					var barrier = instance_create_depth(oPlayer_act2.x, oPlayer_act2.y, 0, oCutsceneBarrier);
					barrier.cutscene_id = "cutscene hero ending spawn engineer";
					instance_destroy(barrier_instance);
				}
				
				
				barrier_instance.cutscene_frames++;
			}
			break;
			
		case "cutscene hero ending spawn engineer":
		if instance_exists(oTextbox) && barrier_instance.cutscene_frames == 0 {
				break;
			}
			else {
				
				if barrier_instance.cutscene_frames == 0 {
					global.cutscene = true;
					scr_move_object(10, 0, 35, oNpc_Engineer);
				}
				
				if barrier_instance.cutscene_frames == 35 {
					oPlayer_act2.interacting_with = "npc engineer hero ending";
					create_textbox("hero ending spawn engineer");
					
					global.cutscene = false;
					
					var barrier = instance_create_depth(oPlayer_act2.x, oPlayer_act2.y, 0, oCutsceneBarrier);
					barrier.cutscene_id = "cutscene hero ending finish";
					instance_destroy(barrier_instance);
				}
				
				
				barrier_instance.cutscene_frames++;
			}
			break;
			
		case "cutscene hero ending finish":
		if instance_exists(oTextbox) && barrier_instance.cutscene_frames == 0 {
				break;
			}
			else {
				
				if barrier_instance.cutscene_frames == 0 {
					global.cutscene = true;
					scr_move_object(-10, 0, 35, oNpc_Engineer);
					
					var inst = instance_create_depth(0, 0, -999, oSceneTransition);
					inst.destination_room = rTitlescreen;
				}
				
				
				
				
				barrier_instance.cutscene_frames++;
			}
			break;
			
		case "cutscene freedom ending":
			
			
			if barrier_instance.cutscene_frames == 0 {
				global.cutscene = true;
				oNpc_Helicopter.image_xscale = oNpc_Helicopter.instance_image_xscale;
				scr_move_object(3, 0, 600, oNpc_Helicopter);
			}
			
			if barrier_instance.cutscene_frames == 300 {
					
					var inst = instance_create_depth(0, 0, -999, oSceneTransition);
					inst.destination_room = rTitlescreen;
				}
			
			oPlayer_act2.x = oNpc_Helicopter.x + 32;
			oPlayer_act2.y = oNpc_Helicopter.y - 40;
			
			barrier_instance.x = oPlayer_act2.x;
			barrier_instance.y = oPlayer_act2.y;
			
			barrier_instance.cutscene_frames++;
			break;
		
	}
	
	
		
}