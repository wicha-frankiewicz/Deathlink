act_text = "Act I";
act = 1;
level = 1;
level_type = 0;

//first index represents the level type
// 0 = dont die level
// 1 = die level
//2nd index represents the level index
level_text[0, 0] = "Welcome!";
level_text[0, 1] = "The spike is your friend!";
level_text[0, 2] = "Haha, just kidding...";
level_text[0, 3] = "This ones impossible";
level_text[0, 4] = "...";
level_text[0, 5] = "Just die";

//the frames yout have to beat the dying levels
level_frames[0] = 600; //10 seconds
level_frames[1] = 600; //10 seconds
level_frames[2] = 1200; //20 sec
level_frames[3] = 2400; //40 sec
level_frames[4] = 3000; //50 sec
level_frames[5] = 2400; //40 sec

camera_zoom_frames = 100;
camera_zoom_timer = 0;

room_transition_frames = 60;
room_transition_timer = 0;

level_timer = 0;

level_timer_seconds = 0; //the time we display

for (var i = 0; i < 10; i++)
{
	level_text[1, i] = "DIE";
}

ui_col = c_black;

text_col = c_white;

//for the dying levels
level_complete = false;
level_was_completed = false;

time_col = c_white;

//for the type 0 levels
act_1_died = false;
glitch_cutscene = false;

glitch_cutscene_frames = 300;
glitch_cutscene_timer = 0;

ignore_death_frames = 5;
ignore_death_timer = 0;

//for the glitch cutscene
glitch_col_1 = make_color_rgb(irandom(255), irandom(255), irandom(255));
glitch_col_2 = make_color_rgb(irandom(255), irandom(255), irandom(255));
glitch_col_3 = make_color_rgb(irandom(255), irandom(255), irandom(255));
glitch_col_4 = make_color_rgb(irandom(255), irandom(255), irandom(255));

glitch_x1 = 0;
glitch_x2 = 0;
glitch_y1 = 0;

glitch_text_x = 0;
glitch_text_y = 0;
glitch_text_scale = 1;

random_timer_1 = irandom_range(5, 50);
random_timer_2 = irandom_range(5, 50);
random_timer_3 = irandom_range(5, 50);
random_timer_4 = irandom_range(5, 15);

glitch_draw_frames_1 = irandom_range(5, 30);
glitch_draw_frames_2 = irandom_range(5, 30);
glitch_draw_frames_3 = irandom_range(5, 30);
glitch_draw_frames_4 = irandom_range(5, 30);

glitch_timer = 0;

