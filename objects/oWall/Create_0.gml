/// @description Insert description here
// You can write your code in this editor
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
sin_period_frames = 0;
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