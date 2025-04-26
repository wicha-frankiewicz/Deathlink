draw_set_font(fntMenu);
draw_set_valign(fa_bottom);
draw_set_halign(fa_center);

//pause menu
switch(global.act) {
	case 1:
	case 2:
	case 3:
		option[0, 0] = "Resume";
		option[0, 1] = "Return To Title Screen";

		option[1, 0] = "Yes";
		option[1, 1] = "No";
		break;
		
	case 1.5:
		option[0, 0] = "Resume";
		option[0, 1] = "Restart Level";
		option[0, 2] = "Skip Level";
		option[0, 3] = "Return To Title Screen";

		option[1, 0] = "Yes";
		option[1, 1] = "No";
		
		option[2, 0] = "Yes";
		option[2, 1] = "No";
		
		option[3, 0] = "Yes";
		option[3, 1] = "No";
		break;
}

col_default = c_white;
highlight = c_yellow;

//start on title screen menu
menu_level = 0;

pos = 0;

option_y_offset = string_height(option[0, 0]);

r_intensity = 255;

frames = 0;

width = 0;
height = 0;
option_border = 48;

above_text = "";
below_text = "";
