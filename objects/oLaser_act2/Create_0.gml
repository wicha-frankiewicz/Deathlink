
event_inherited();

mask_index = sPixel;
sprite_index = -1;

col = c_red; //default colour

x_start = x;
y_start = y;
x_end = x;
y_end = y;

// L, R, U, or D, default is D
point_dir = "D";

//laser in act 2 can only collide with walls
collision_obj_1 = oWall_act2;
collision_obj_2 = noone;

collision_plyr = oPlayer_act2;



