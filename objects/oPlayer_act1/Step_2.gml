//deal with collisions with moving platforms
collision_obj = instance_place(x, y, oWall_act1);
if collision_obj != noone {
	var subpixel = 0.25;
	//moving in x and y direction
	if collision_obj.x_vel != 0 && collision_obj.y_vel != 0 {
		//find the closest way out
		var x_pos_left = x;
		var x_pos_right = x
		var y_pos_up = y;
		var y_pos_down = y;
		var count = 0;
		while place_meeting(x, y, collision_obj) {
			count++;
			x_pos_left -= subpixel;
			x_pos_right += subpixel;
			y_pos_up -= subpixel;
			y_pos_down += subpixel;
			if !place_meeting(x_pos_left, y, oWall_act1) {
				x = x_pos_left;
				break;
			}
			if !place_meeting(x_pos_right, y, oWall_act1) {
				x = x_pos_right;
				break;
			}
			if !place_meeting(x, y_pos_up, oWall_act1) {
				y = y_pos_up;
				break;
			}
			if !place_meeting(x, y_pos_down, oWall_act1) {
				y = y_pos_down;
				break;
			}
				
		}
	}
	else {		
		//moving in x direction (right)
		if collision_obj.x_vel > 0 {
			while place_meeting(x, y, collision_obj) {
				x += subpixel;
			}
		}
		//moving in x direction (left)
		else if collision_obj.x_vel < 0 {
			while place_meeting(x, y, collision_obj) {
				x -= subpixel;
			}
		}
		//moving in y direction (down)
		else if collision_obj.y_vel > 0 {
			while place_meeting(x, y, collision_obj) {
				y += subpixel;
			}
		}		
		//moving in y direction (up)
		else if collision_obj.y_vel < 0 {
			while place_meeting(x, y, collision_obj) {
				y -= subpixel;
			}
		}
	}
}

//snap to top of platform if standing on a moving platform
//and move with the platform
if on_ground && place_meeting(x, y+16, oWall_act1) {
	collision_obj = instance_place(x, y+16, oWall_act1);
	//snapping to platform
	if abs(collision_obj.y_vel) < 16 {
		var subpixel = 0.25;
		while !place_meeting(x, y, oWall_act1) {
			y += subpixel;
		}
		while place_meeting(x, y, oWall_act1)
		{
			y -= subpixel;
		}
		y_vel = 0;
		if collision_obj.x_stick == true {
			x += collision_obj.x_vel;
		}
	}
	else if collision_obj.y_vel <= -16 {	//if the platform is moving up very fast, we want it to launch the player
		y_vel = collision_obj.y_vel;
	}
	
}


