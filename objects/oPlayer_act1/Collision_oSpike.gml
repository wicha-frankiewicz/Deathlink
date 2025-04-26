


collision_obj = instance_place(x, y, oSpike);
if collision_obj.object_index == oLaser {
	collision_obj.x = collision_obj.x_temp;
	collision_obj.y = collision_obj.y_temp;
}
if !collision_obj.create_ghost {
	if oAct_1_UI.level_type == 0 && !oAct_1_UI.glitch_cutscene {
		oAct_1_UI.act_1_died = true;
	}
	else {
		if room == rAct_1_room_6b {
			instance_destroy(oAct_1_UI);
			instance_destroy(oCameraBorderLeft);
			instance_destroy(oCameraBorderRight);
			instance_destroy(oCameraBorderUp);
			room_goto(rAct_2_init);
		}
		else {
			if oAct_1_UI.level_type == 1 && !oAct_1_UI.level_was_completed {
				oAct_1_UI.level_complete = true;
			}
		}
	}
}
else {
	instance_create_depth(x, y, -1, oGhostWall);
	if collision_obj.ghost_object {
		instance_destroy(collision_obj);
	}

	x = spawn_x;
	y = spawn_y;
	pos_array = array_create(16, [x, y]);
}