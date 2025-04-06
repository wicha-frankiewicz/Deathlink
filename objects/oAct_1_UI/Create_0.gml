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
for (var i = 0; i < 10; i++)
{
	level_text[1, i] = "DIE";
}

ui_col = c_black;

text_col = c_white;
