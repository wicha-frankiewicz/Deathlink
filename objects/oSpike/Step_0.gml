switch (move_type) {
	//static
	case 0: {
		exit;
	}
	//horizontal sin movement
	case 1: {
		x = base_xpos + sin_amplitude*sin(frame/sin_period_frames);
		frame++
		break;
	}
	//vertiacl sin movement
	case 2: {
		y = base_ypos + sin_amplitude*sin(frame/sin_period_frames);
		frame++
		break;
	}
}