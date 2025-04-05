switch (move_type) {
	//static
	case 0: {
		exit;
	}
	//horizontal sin movement
	case 1: {
		x = base_xpos + sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi);
		frame++
		x_vel = sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi) - sin_dir*sin_amplitude*sin(((frame-1)/sin_period_frames) * 2 * pi)
		show_debug_message(string(x_vel));
		break;
	}
	//vertiacl sin movement
	case 2: {
		y = base_ypos + sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi);
		frame++
		y_vel = sin_dir*sin_amplitude*sin((frame/sin_period_frames) * 2 * pi) - sin_dir*sin_amplitude*sin(((frame-1)/sin_period_frames) * 2 * pi)
		break;
	}
}