

collision_obj = instance_place(x, y, oSpike);
if collision_obj.object_index == oLaser_act2 {
	collision_obj.x = collision_obj.x_temp;
	collision_obj.y = collision_obj.y_temp;
}

if collision_obj.object_index == oLaser_act2 && collision_obj.col == c_white {
	//do nothing to the player
}
else {
	x = spawn_x;
	y = spawn_y;
}