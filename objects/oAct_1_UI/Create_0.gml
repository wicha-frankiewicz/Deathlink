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
level_frames[3] = 1200; //20 sec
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
