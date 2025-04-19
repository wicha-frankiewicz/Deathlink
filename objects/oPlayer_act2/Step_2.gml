if place_meeting(x, y, oNpcTemplate) {
	collision_obj = instance_place(x, y, oNpcTemplate);	
}
else if place_meeting(x, y, oWall_act2) {
	collision_obj = instance_place(x, y, oWall_act2);	
}
else {
	collision_obj = noone	
}

if collision_obj != noone {

	if collision_obj.x_vel != 0 && collision_obj.y_vel == 0 {
		x += collision_obj.x_vel;	
	}
	else if collision_obj.x_vel == 0 && collision_obj.y_vel != 0 {
		y += collision_obj.y_vel;	
	}
}