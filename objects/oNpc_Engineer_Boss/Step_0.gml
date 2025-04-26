depth = 10;

if instance_exists(oMenu) {
	exit;	
}


//decide what phase to use
if !global.npc_engineer_fight_won && hp != 0 {
	if hp > 20 {
		phase = 1;
	}
	else if hp > 10 {
		phase = 2;
	}
	else if hp > 0{
		phase = 3;
	}
	else if hp <= 0 {
		phase = 4; //defeated
	}
}
else if global.npc_engineer_fight_won && hp != 0 {
	phase = 5; //kill the engineer	
}

x_dir = clamp(x_spd, -1, 1);
y_dir = clamp(y_spd, -1, 1);

//phase 1: engineer bounces around and spawns
//obstacles when bounding on walls
if phase == 1 {
	if  !phase_1_setup {
		x_spd = 3; 
		phase_1_setup = true;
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
	
	
	//deal with wall collisions 
	//Y COLLISIONS
	if place_meeting(x, y + y_spd, oWall_act2) {
		var subpixel = 0.25;
		while !place_meeting(x, y + subpixel, oWall_act2) {
			y += subpixel*y_dir;	
		}
		y_spd = -6;
		bounce_boost_timer = bounce_boost_frames;
		
		if hp <= 27 {
			var projectile = instance_create_depth(x, y + 32, -100, oBoss_Phase_1_Attack);
			projectile.dir = "up";
		}
		
	}
	else {
		y += y_spd;	
	}
	
	//X COLLISIONS
	if place_meeting(x + x_spd, y, oWall_act2) {
		var subpixel = 0.25*x_dir;
		while !place_meeting(x + subpixel, y, oWall_act2) {
			x += subpixel;	
		}
		if x_spd < 0 && hp <= 27 {
			var projectile = instance_create_depth(x - 32, y, -100, oBoss_Phase_1_Attack);
			projectile.dir = "right";
		}
		else if hp <= 27 {
			var projectile = instance_create_depth(x + 32, y, -100, oBoss_Phase_1_Attack);
			projectile.dir = "left";	
		}
		
		x_spd = -x_spd;
		
	}
	else {
		x += x_spd;	
	}	
}
// phase 2:
// boss bounces diagonally around the arena and spawns projectiles
else if phase == 2 {
	if !phase_2_setup {
		if image_alpha > 0 && phase_2_setup_timer < phase_2_setup_frames {
			image_alpha -= 0.01;	
		}
		else if phase_2_setup_timer < phase_2_setup_frames {
			phase_2_setup_timer++;
			if phase_2_setup_timer == 1 {
				angle = 0;
				x = 640;
				y = 360;
				x_spd = 4;
				y_spd = 4;
			}
		}
		else if image_alpha < 1 && phase_2_setup_timer == phase_2_setup_frames {
			image_alpha += 0.01;
			show_debug_message(image_alpha);
		}
		else {
			phase_2_setup = true;	
		}
	}
	else {
		angle -= 2;
		//deal with wall collisions 
		//Y COLLISIONS
		if place_meeting(x, y + y_spd, oWall_act2) {
			var subpixel = 0.25*y_dir;
			while !place_meeting(x, y + subpixel, oWall_act2) {
				y += subpixel;	
			}
			if y_spd < 0 {
				var projectile = instance_create_depth(x, y - 32, -100, oBoss_Phase_1_Attack);
				projectile.dir = "down";
			}
			else {
				var projectile = instance_create_depth(x, y + 32, -100, oBoss_Phase_1_Attack);
				projectile.dir = "up";	
			}
			y_spd = -y_spd;
		
		}
		else {
			y += y_spd;	
		}
	
		//X COLLISIONS
		if place_meeting(x + x_spd, y, oWall_act2) {
			var subpixel = 0.25*x_dir;
			while !place_meeting(x + subpixel, y, oWall_act2) {
				x += subpixel;	
			}
			if x_spd < 0 {
				var projectile = instance_create_depth(x - 32, y, -100, oBoss_Phase_1_Attack);
				projectile.dir = "right";
			}
			else {
				var projectile = instance_create_depth(x + 32, y, -100, oBoss_Phase_1_Attack);
				projectile.dir = "left";	
			}
			x_spd = -x_spd;
		
		}
		else {
			x += x_spd;	
		}	
	}
}
else if phase == 3 {
	if !phase_3_setup {
		if image_alpha > 0 && phase_3_setup_timer < phase_3_setup_frames {
			image_alpha -= 0.01;	
		}
		else if phase_3_setup_timer < phase_3_setup_frames {
			phase_3_setup_timer++;
			if phase_3_setup_timer == 1 {
				angle = 0;
				x = 640;
				y = 360;
				x_spd = -6;
				y_spd = -6;
			}
		}
		else if image_alpha < 1 && phase_3_setup_timer == phase_3_setup_frames {
			image_alpha += 0.01;
			show_debug_message(image_alpha);
		}
		else {
			phase_3_setup = true;	
		}
		
	}
	else {
		angle += 4;
		//deal with wall collisions 
		//Y COLLISIONS
		if place_meeting(x, y + y_spd, oWall_act2) {
			var subpixel = 0.25*y_dir;
			while !place_meeting(x, y + subpixel, oWall_act2) {
				y += subpixel;	
			}
			if y_spd < 0 {
				var projectile = instance_create_depth(x, y - 32, -100, oBoss_Phase_1_Attack);
				projectile.dir = "down";
			}
			else {
				var projectile = instance_create_depth(x, y + 32, -100, oBoss_Phase_1_Attack);
				projectile.dir = "up";	
			}
			y_spd = -y_spd;
		
		}
		else {
			y += y_spd;	
		}
	
		//X COLLISIONS
		if place_meeting(x + x_spd, y, oWall_act2) {
			var subpixel = 0.25*x_dir;
			while !place_meeting(x + subpixel, y, oWall_act2) {
				x += subpixel;	
			}
			if x_spd < 0 {
				var projectile = instance_create_depth(x - 32, y, -100, oBoss_Phase_1_Attack);
				projectile.dir = "right";
			}
			else {
				var projectile = instance_create_depth(x + 32, y, -100, oBoss_Phase_1_Attack);
				projectile.dir = "left";	
			}
			x_spd = -x_spd;
		
		}
		else {
			x += x_spd;	
		}	
	}
}
else if phase == 5 {
	x = 640;
	y = 360;
	angle += 3;
}

if hp == 0 && !instance_exists(oSceneTransition) && !global.npc_engineer_fight_won{
	global.npc_engineer_fighting = false;
	global.npc_engineer_fight_won = true;
	var transition = instance_create_depth(0, 0, -999, oSceneTransition);
	transition.destination_room = rAct_2_room_9;
}
else if hp == 0 && !instance_exists(oSceneTransition) && global.npc_engineer_fight_won {
	global.npc_engineer_fighting = false;
	global.npc_engineer_killed = true;
	global.kills++;
	var transition = instance_create_depth(0, 0, -999, oSceneTransition);
	transition.destination_room = rAct_2_room_9;
}

if instance_exists(oSceneTransition) {
	if oSceneTransition.alpha == 1 {
		oPlayer_act2.x = 720;
		oPlayer_act2.y = 360;
	}
}	