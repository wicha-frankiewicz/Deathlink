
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
	}
		
}