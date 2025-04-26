if oPlayer_act2.hp > 0 {
	get_player_inputs();
}

if instance_exists(oPlayer_act2) {
	x = oPlayer_act2.x;
	y = oPlayer_act2.y;
}

//logic to start the animation
if spaceKeyPressed && image_index == 0 && !attacking {
	audio_play_sound(sndSlash, 1, false, 0.5, 0, random_range(0.8, 1.2));
	attacking = true;
	animation_forward = true;
}
else if spaceKeyPressed && image_index == (image_number - 1) && !attacking {
	audio_play_sound(sndSlash, 1, false, 0.5, 0, random_range(0.8, 1.2));
	attacking = true;	
	animation_forward = false;
}

//animation logic
if attacking && animation_forward {
	//animate forwards at 12 fps
	if animation_frame % 1 == 0 {
		image_index++;	
	}
	animation_frame++
}
else if attacking && !animation_forward {
	if animation_frame % 1 == 0 {
		image_index--;	
	}
	animation_frame++
}

//logic to stop the animation
if image_index == 0 && attacking && !animation_forward {
	attacking = false;
	animation_frame = 0;
}
else if image_index == (image_number - 1) && attacking && animation_forward {
	attacking = false;
	animation_frame = 0;
}

//angle logic

if oPlayer_act2.x_dir == 1 && oPlayer_act2.y_dir == 0 {
	//attack right
	image_angle = 0;
}
else if oPlayer_act2.x_dir == 1 && oPlayer_act2.y_dir == -1 {
	//up right
	image_angle = 45;
}
else if oPlayer_act2.x_dir == 0 && oPlayer_act2.y_dir == -1 {
	//up
	image_angle = 90;
}
else if oPlayer_act2.x_dir == -1 && oPlayer_act2.y_dir == -1 {
	//up left
	image_angle = 135;
}
else if oPlayer_act2.x_dir == -1 && oPlayer_act2.y_dir == 0 {
	//left
	image_angle = 180;
}
else if oPlayer_act2.x_dir == -1 && oPlayer_act2.y_dir == 1 {
	//down left
	image_angle = 225;
}
else if oPlayer_act2.x_dir == 0 && oPlayer_act2.y_dir == 1 {
	//up right
	image_angle = 270;
}
else if oPlayer_act2.x_dir == 1 && oPlayer_act2.y_dir == 1 {
	//up right
	image_angle = 315;
}
