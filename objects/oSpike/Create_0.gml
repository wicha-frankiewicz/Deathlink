

// Inherit the parent event
event_inherited();
create_ghost = false;
ghost_object = true;	//determines if obj is destroyed after creating a ghost

sprite_index = -1;
mask_index = sSpike;

col = c_black;
glitch_timer = irandom_range(5, 10);
glitch_col = make_color_hsv(irandom(255), irandom(255), irandom(255));

orientation = 0; //in dregrees, configure for the instance

