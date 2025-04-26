depth = 10;

if instance_exists(oMenu) {
	exit;	
}

get_player_inputs();

if shiftKeyPressed {
	move_spd = 8;	
}
else {
	move_spd = 5;	
}

if !instance_exists(oTextbox) && !global.cutscene {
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


if place_meeting(x, y + y_vel, oWall_act2) {
	var subpixel = 0.1
	while !place_meeting(x, y + subpixel*y_dir, oWall_act2) {
		y += subpixel*y_dir;
	}
	y_vel = 0;
}

if hp > 0 {
	x += x_vel;
	y += y_vel;
}

if !instance_exists(oTextbox) {
	interacting_with = "";	
}

if invincibility_timer > 0 {
	if hp > 0 {
		invincibility_timer--;
	}
	
	//make the player flash during invincibility
	if invincibility_timer % 10 == 0 {
		image_alpha = 0.25;	
	}
	if (invincibility_timer + 5) % 10 == 0 {
		image_alpha = 1;	
	}
}
else {
	image_alpha = 1;
}


if hp == 0 && !instance_exists(oSceneTransition){
	global.npc_engineer_fighting = false;
	var transition = instance_create_depth(0, 0, -999, oSceneTransition);
	transition.destination_room = rAct_2_room_9;
}

if instance_exists(oSceneTransition) {
	if oSceneTransition.alpha == 1 {
		oPlayer_act2.x = 720;
		oPlayer_act2.y = 360;
	}
}	
