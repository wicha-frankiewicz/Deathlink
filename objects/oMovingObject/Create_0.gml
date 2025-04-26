
x_temp = x;
y_temp = y;

depth = 1;

frame = 0;
base_xpos = x;
base_ypos = y;

x_vel = 0;
y_vel = 0;


move_type = 0;	//static by default
				//to use any other move_type, configure for the instance

//for sin movements (move_type 1-2)
sin_amplitude = 0;		
sin_period_frames = 0;	//also used for the sin curve in launch movements (type 5)
sin_dir = 1;

//for move type 3 (sin movement in x and y direction)

x_sin_amplitude = 0;
y_sin_amplitude = 0;
x_sin_period_frames = 0;
y_sin_period_frames = 0;
x_sin_dir = 1;
y_sin_dir = 1;

//for move type 4 (circular or eliptical movement)

x_radius = 0;
y_radius = 0;
period_frames = 0;
circle_dir = 1;

//for move type 5 (launch movement)

launched = false;
launching = false;
x_launch_offset = 0;
y_launch_offset = 0;
launch_sin_val = 0;
x_launch_vel = 0;
y_launch_vel = 0;
launch_threshold = 0;	//use a sin curve, and when the value is above the threshold,
						//activate the launch. Retract the launch when below threshold