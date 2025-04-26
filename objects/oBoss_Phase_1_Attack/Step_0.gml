depth = 10;

if instance_exists(oMenu) {
	exit;	
}

switch(dir){
	case "up":
		x_vel = 0;
		y_vel--;
		if y_vel < -10 {
			y_vel = -10;	
		}
		break;
	case "down":
		x_vel = 0;
		y_vel++;
		if y_vel > 10 {
			y_vel = 10;	
		}
		break;
		
	case "left":
		x_vel--;
		y_vel = 0;
		if x_vel < -10 {
			x_vel = -10;
		}
		break;
		
	case "right":
		x_vel++;
		y_vel = 0;
		if x_vel > 10 {
			x_vel = 10;
		}
		break;
}

x += x_vel;
y += y_vel;


despawn_timer++;

if despawn_timer >= despawn_frames {
	instance_destroy();	
}