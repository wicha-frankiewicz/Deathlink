depth = 10;

if instance_exists(oMenu) {
	exit;	
}

if room = rAct_2_arena {
	visible = false;	
}
else {
	visible = true;	
}

get_player_inputs();

if shiftKeyPressed {
	move_spd = 8;	
}
else {
	move_spd = 5;	
}

if !instance_exists(oTextbox) && !global.cutscene && !instance_exists(oSceneTransition) {
	x_dir = rightKey - leftKey;
	y_dir = downKey - upKey;
}
else {
	x_dir = 0;
	y_dir = 0;
}
if x_dir != 0 && y_dir != 0 {
	// multiply diagonal movement by 1/root(2) so the speed is the same
	move_factor = 1/sqrt(2);
}
else {
	move_factor = 1;	
}

x_vel = move_spd*x_dir*move_factor;
y_vel = move_spd*y_dir*move_factor;

//deal with collisions

if place_meeting(x + x_vel, y, oWall_act2) {
	var subpixel = 0.1;
	while !place_meeting(x+subpixel*x_dir, y, oWall_act2) {
		x += subpixel*x_dir;
	}
	x_vel = 0;
}
else if place_meeting(x + x_vel, y, oNpcTemplate) {
	var subpixel = 0.1;
	while !place_meeting(x+subpixel*x_dir, y, oNpcTemplate) {
		x += subpixel*x_dir;
	}
	x_vel = 0;
}

if place_meeting(x, y + y_vel, oWall_act2) {
	var subpixel = 0.1
	while !place_meeting(x, y + subpixel*y_dir, oWall_act2) {
		y += subpixel*y_dir;
	}
	y_vel = 0;
}
else if place_meeting(x, y + y_vel, oNpcTemplate) {
	var subpixel = 0.1
	while !place_meeting(x, y + subpixel*y_dir, oNpcTemplate) {
		y += subpixel*y_dir;
	}
	y_vel = 0;
}




x += x_vel;
y += y_vel;

if !instance_exists(oTextbox) {
	if instance_exists(oNpcTemplate) {
		interacting_with = instance_nearest(x, y, oNpcTemplate).text_id;
	}
}

