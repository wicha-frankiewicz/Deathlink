/// @description Insert description here
// You can write your code in this editor

//phase 1: engineer bounces around and spawns
//obstacles when bounding on walls
if phase == 1 {
	if x_spd == 0 {
		//setting upt the x spd	
		x_spd = 3; 
	}
	angle += 1;
	if bounce_boost_timer <= 0 {
		y_spd += y_gravity;
	}
	else {
		bounce_boost_timer --;
	}
	if y_spd >= terminal_velocity {
		y_spd = terminal_velocity;	
	}
	
	x_dir = clamp(x_spd, -1, 1);
	y_dir = clamp(y_spd, -1, 1);
	
	//deal with wall collisions
	if place_meeting(x, y + y_spd, oWall_act2) {
		var subpixel = 0.25;
		while !place_meeting(x, y + subpixel, oWall_act2) {
			y += subpixel*y_dir;	
		}
		y_spd = -6;
		bounce_boost_timer = bounce_boost_frames;
		//TODO: spawn projectiles on wall bouce
		
	}
	else {
		y += y_spd;	
	}
	
	if place_meeting(x + x_spd, y, oWall_act2) {
		var subpixel = 0.25*x_dir;
		while !place_meeting(x + subpixel, y, oWall_act2) {
			x += subpixel;	
		}
		x_spd = -x_spd;
		//TODO: spawn projectiles on wall bouce
		
	}
	else {
		x += x_spd;	
	}
	
	
	
}