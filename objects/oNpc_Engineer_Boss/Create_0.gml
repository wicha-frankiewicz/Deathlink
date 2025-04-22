

// Inherit the parent event
event_inherited();

phase = 1;

sprite_index = sNpcEngineer_Manic_Walking;

//for drawing the "spacebar to attack" text
text_alpha = 0;
frame = 0;

animation_frame = 0;

x_spd = 0;
y_spd = 0;

x_dir = 1;
y_dir = 1;

//for phase 1
y_gravity = 0.25;
terminal_velocity = 4;
bounce_boost_timer = 0;
bounce_boost_frames = 20;

angle = 0;

if !global.npc_engineer_fight_won {
	hp = 30;
}
else {
	hp = 10;	
}

invincibility_timer = 0;
invincibility_frames = 15;

phase_1_setup = false;

phase_2_setup = false;
phase_2_setup_frames = 30;
phase_2_setup_timer = 0;

phase_3_setup = false;
phase_3_setup_frames = 30;
phase_3_setup_timer = 0;

