depth = 10;

if instance_exists(oMenu) {
	exit;	
}

get_player_inputs();

//restarting the level for the dying levels
if rKeyPressed {
	oAct_1_UI.level_timer = 1;	
}

//deal with x movement


x_dir = rightKey - leftKey;

if instance_exists(oSceneTransition) {
	x_dir = 0;	
}

if (oAct_1_UI.level_timer <= 0 || oAct_1_UI.level_was_completed) && oAct_1_UI.level_type == 1 {
	x_vel = 0;
	y_vel = 0;
	exit;
}
else if oAct_1_UI.level_type == 0 && oAct_1_UI.glitch_cutscene {
	x_vel = 0;
	y_vel = 0;
	exit;
}

x_vel += x_dir*x_accel;

x_vel = clamp(x_vel, -x_top_spd, x_top_spd);

if x_dir == 0 {
	x_vel -= x_vel/4;
}


//check wall collision in the x direction
if place_meeting(x + x_vel, y, oWall_act1) {
	var subpixel = 0.05;
	var moving_dir = clamp(x_vel, -1, 1);
	while !place_meeting(x + subpixel*moving_dir, y, oWall_act1) {
		x += subpixel*moving_dir;
	}
	x_vel = 0;
}

//aply changes to x pos
x += x_vel;



//deal with y movement

//jump buffering
if jumpKeyPressed && !on_ground {
	jump_buffer_time = jump_buffer_frames;
}
if !jumpKey {
	jump_buffer_time = 0;
}
if jump_buffer_time > 0 {
	jump_buffer_time--;
}

//deal with jumps
if ((on_ground || coyote_jump_time > 0) && jumpKeyPressed) || (on_ground && jumpKey && jump_buffer_time > 0){
	jump_hold_time = jump_hold_frames;
	y_vel = jump_vel; //jump_vel is a negative value
	coyote_hang_time = 0;
	coyote_jump_time = 0;
	on_ground = false;
}
if jump_hold_time > 0 {
	jump_hold_time--;
}
if !jumpKey {
	jump_hold_time = 0;
}

//falling, and falling off platforms
if (on_ground) {
	//if y_vel is very high (negative) we are probably being launched by a platform
	if y_vel > -16 {
		y_vel = 0;
	}
	coyote_hang_time = coyote_hang_frames;
	coyote_jump_time = coyote_jump_frames;
}
else if jump_hold_time <= 0 && !on_ground {
	if coyote_hang_time > 0 {
		coyote_hang_time--;
	}
	else {
		y_vel += y_gravity;
	}
	if coyote_jump_time > 0 {coyote_jump_time--;};
	
	y_vel = clamp(y_vel, max_up_vel, terminal_velocity);
}
if on_ground && !place_meeting(x, y+1, oWall_act1) {
	on_ground = false;
}



//deal with collisions in the y direction
if place_meeting(x, y + y_vel, oWall_act1) {
	var subpixel = 0.25;
	var moving_dir = clamp(y_vel, -1, 1);
	while !place_meeting(x, y + subpixel*moving_dir, oWall_act1) {
		y += subpixel*moving_dir;
	}
	//if the collision is with ground
	if place_meeting(x, y+1, oWall_act1) {
	on_ground = true;
	}
	//if y_vel is very high we are probably being launched by a platform
	if y_vel > -16 { 
		y_vel = 0;
	}
}

//apply changes to y pos
y += y_vel;


