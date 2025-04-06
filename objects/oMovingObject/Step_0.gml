switch (move_type) {
	//static
	case 0: {
		exit;
	}
	//horizontal sin movement
	case 1: {
		x = base_xpos + sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi);
		frame++
		x_vel = sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi) - sin_dir*sin_amplitude*sin(((frame-1)/sin_period_frames) * 2 * pi);
		break;
	}
	//vertical sin movement
	case 2: {
		y = base_ypos + sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi);
		frame++
		y_vel = sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi) - sin_dir*sin_amplitude*sin(((frame-1)/sin_period_frames) * 2 * pi);
		break;
	}
	//vertical and horizontal sin movement
	case 3: {
		x = base_xpos + x_sin_dir*x_sin_amplitude*sin((frame/x_sin_period_frames) * 2 * pi);
		y = base_ypos + y_sin_dir*y_sin_amplitude*sin((frame/y_sin_period_frames) * 2 * pi);
		frame++;
		x_vel = x_sin_dir*x_sin_amplitude*sin((frame/x_sin_period_frames) * 2 * pi) - x_sin_dir*x_sin_amplitude*sin(((frame-1)/x_sin_period_frames) * 2 * pi);
		y_vel = y_sin_dir*y_sin_amplitude*sin((frame/y_sin_period_frames) * 2 * pi) - y_sin_dir*y_sin_amplitude*sin(((frame-1)/y_sin_period_frames) * 2 * pi);
		break;
	}
	//circular/eliptical movement
	case 4: {
		if circle_dir == 1 {
			x = base_xpos + circle_dir*x_radius*cos((frame/period_frames) * 2 * pi);
			y = base_ypos + circle_dir*y_radius*sin((frame/period_frames) * 2 * pi);
			
			x_vel = circle_dir*x_radius*cos(((frame+1)/period_frames) * 2 * pi) - circle_dir*x_radius*cos((frame/period_frames) * 2 * pi);
			y_vel = circle_dir*y_radius*sin(((frame+1)/period_frames) * 2 * pi) - circle_dir*y_radius*sin((frame/period_frames) * 2 * pi);
		}
		else {
			x = base_xpos + circle_dir*x_radius*sin((frame/period_frames) * 2 * pi);
			y = base_ypos + circle_dir*y_radius*cos((frame/period_frames) * 2 * pi);
			
			x_vel = circle_dir*x_radius*sin(((frame+1)/period_frames) * 2 * pi) - circle_dir*x_radius*sin((frame/period_frames) * 2 * pi);
			y_vel = circle_dir*y_radius*cos(((frame+1)/period_frames) * 2 * pi) - circle_dir*y_radius*cos((frame/period_frames) * 2 * pi);
		}
		frame++;
	}
 }