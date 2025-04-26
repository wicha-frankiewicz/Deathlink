//for figuring out velocity of moving obj later
x_temp = x;
y_temp = y;

if instance_exists(oAct_1_UI) {
	if oAct_1_UI.glitch_cutscene || oAct_1_UI.level_was_completed {
		exit;	
	}
}

if instance_exists(oMenu) {
	exit;	
}



switch (move_type) {
	//static
	case 0: {
		exit;
	}
	//horizontal sin movement
	case 1: {
		x = base_xpos + sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi);
		break;
	}
	//vertical sin movement
	case 2: {
		y = base_ypos + sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi);
		break;
	}
	//vertical and horizontal sin movement
	case 3: {
		x = base_xpos + x_sin_dir*x_sin_amplitude*sin((frame/x_sin_period_frames) * 2 * pi);
		y = base_ypos + y_sin_dir*y_sin_amplitude*sin((frame/y_sin_period_frames) * 2 * pi);
		break;
	}
	//circular/eliptical movement
	case 4: {
		if circle_dir == 1 {
			x = base_xpos + circle_dir*x_radius*cos((frame/period_frames) * 2 * pi);
			y = base_ypos + circle_dir*y_radius*sin((frame/period_frames) * 2 * pi);
		}
		else {
			x = base_xpos + circle_dir*x_radius*sin((frame/period_frames) * 2 * pi);
			y = base_ypos + circle_dir*y_radius*cos((frame/period_frames) * 2 * pi);
		}
		break;
	}
	//launch movement
	case 5: {
		launch_sin_val = sin(frame/sin_period_frames);
		if (launch_sin_val > launch_threshold) && launched == false {
			launched = true;
			launching = true;
		}
		else if (launch_sin_val < launch_threshold) && launched == true {
			launched = false;
			launching = true;
		}
		
		if launching && launched {
			show_debug_message("launching");
			x += x_launch_vel;
			y += y_launch_vel;
			if (x - base_xpos) > x_launch_offset {
				x = base_xpos + x_launch_offset;
				launching = false;
			}
			if (y - base_ypos) < y_launch_offset {
				y = base_ypos + y_launch_offset;
				launching = false;
			}
		}
		if launching && !launched {
			show_debug_message("retracting");
			x -= x_launch_vel;
			y -= y_launch_vel;
			if (x - base_xpos) < 0 {
				x = base_xpos;
				launching = false;
			}
			if (y - base_ypos) > 0 {
				y = base_ypos;
				launching = false;
			}
		}
		break;
		
	}
 }
 
 x_vel = x - x_temp;
 y_vel = y - y_temp;
 
 frame++;
 
 /*
 if x_vel != 0 {
	show_debug_message("x vel = " + string(x_vel));
 }
 if y_vel != 0 {
	show_debug_message("y vel = " + string(y_vel));
 }
 */