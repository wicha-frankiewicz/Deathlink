

x_vel = 0;
x_accel = 1;
x_dir = 0;
x_top_spd = 6;

y_vel = 0;
terminal_velocity = 8;
max_up_vel = -40;
y_gravity = 1;

jump_vel = -10;

on_ground = false;

coyote_hang_frames = 2;
coyote_hang_time = 0;
coyote_jump_frames = 6;
coyote_jump_time = 0;


jump_buffer_frames = 6;
jump_buffer_time = 0;

jump_hold_frames = 10;
jump_hold_time = 0;

collision_obj = noone;

spawn_x = x;
spawn_y = y;

inverted_controls = false;

collision_with_laser = false;

//for drawing the player in the suicide levels
hue = 0;
frames = 0;
ghost_alpha = 0.3;
pos_array = array_create(16, [x, y]);


//set alasing to 2x
display_reset(2, false);
