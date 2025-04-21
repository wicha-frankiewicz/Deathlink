
// Inherit the parent event
event_inherited();

x_start = x;
y_start = y;
x_end = x;
y_end = y;

switch (point_dir) {
	case "L":
		while (!place_meeting(x_end, y_end, collision_obj_1) && abs(x-x_end) < 2000) {
			x_end -= 8;
			
		}
		while (place_meeting(x_end, y_end, collision_obj_1) && abs(x-x_end) < 1998) {
			x_end += 1;
		}
		y_start = y-3;
		y_end = y+3;
		break;
	case "R":
		while (!place_meeting(x_end, y_end, collision_obj_1) && abs(x-x_end) < 2000) {
			x_end += 8;
			
		}
		if instance_place(x_end, y_end, collision_obj_2) == noone {
			while (place_meeting(x_end, y_end, collision_obj_1) && abs(x-x_end) < 1998) {
				x_end -= 1;
			}
		}
		else {
			while (place_meeting(x_end, y_end, collision_obj_2) && abs(x-x_end) < 1998) {
				x_end -= 1;
			}
			x_end += 2;
		}
		y_start = y-3;
		y_end = y+3;
		break;
	case "U":
	y_start += 1;
		while (!place_meeting(x_end, y_end, collision_obj_1) && abs(y-y_end) < 2000) {
			y_end -= 8;
			
		}
		while (place_meeting(x_end, y_end, collision_obj_1) && abs(y-y_end) < 1998) {
			y_end += 1;
		}
		x_start = x-3;
		x_end = x+3;
		y_end -= 1;
		break;
	case "D":
		if col == c_white {
			while (!place_meeting(x_end, y_end, collision_obj_1) && !place_meeting(x_end, y_end, collision_obj_2) && abs(y-y_end) < 2000) {
				y_end += 8;
			
			}
			if instance_place(x_end, y_end, collision_obj_2) == noone && instance_place(x_end, y_end, collision_obj_2) == noone{
				while (place_meeting(x_end, y_end, collision_obj_1) && abs(y-y_end) < 1998) {
					y_end -= 1;
				}
			}
			else {
				while ((place_meeting(x_end, y_end, collision_obj_1) || place_meeting(x_end, y_end, collision_obj_2)) && abs(y-y_end) < 1998) {
					y_end -= 1;
				}
				y_end += 2;
			}
		
			x_start = x-3;
			x_end = x+3;
		}
		else {
			while (!place_meeting(x_end, y_end, collision_obj_1) && abs(x-x_end) < 2000) {
				y_end += 8;
			}
			while (place_meeting(x_end, y_end, collision_obj_1) && abs(x-x_end) < 1998) {
				y_end -= 1;
			}
			x_start = x-3;
			x_end = x+3;
		}
		break;
}

//to fix offset issues, idk why it happens 

//UPDATE:	it was happending because of the collision mask i was using (sSpike) which
//			has different height and width dimensions (and its a large hitbox). I fixed
//			this using a pixel for the collision mask

/*
if point_dir == "D"{
	x_start += 21;
	x_end += 21;
}
if point_dir == "U" {
	x_start += 16;
	x_end += 16;
	y_end -= 21;
}
if point_dir == "R" {
	x_end += 21;
	y_start -= 12;
	y_end -= 12;
}
*/

//show_debug_message([x_start, y_start, x_end, y_end]);



//check for collisions with player now
var x_temp = x;
var y_temp = y;

if collision_rectangle(x_start, y_start, x_end, y_end, collision_plyr, false, true) {
	//so we can use the player's collision logic
	x = collision_plyr.x;
	y = collision_plyr.y;
}



