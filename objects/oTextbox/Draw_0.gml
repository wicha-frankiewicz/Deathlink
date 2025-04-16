get_menu_inputs();

var textbox_x = camera_get_view_width(view_camera[0])/4.6;
var textbox_y = camera_get_view_height(view_camera[0])/1.6;

get_player_inputs();

if !setup {
	setup = true;
	
	draw_set_font(fntSmall);
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
	
	//loop through pages
	//page_count = array_length(text);
	
	for (var p = 0; p < page_count; p++) {
		//store the length of each page string
		text_length[p] = string_length(text[p]);
		text_x_offset[p] = 0;
	}
}

//typing the text
if draw_char < text_length[page] {
	draw_char += text_speed;
	draw_char = clamp(draw_char, 0, text_length[page]);
}

//go to next page
if spaceKeyPressed {
	//if typing is finished
	if draw_char == text_length[page] {
		if page < page_count-1 {
			//go to next page and clear the text
			page++;
			draw_char = 0;
		}
		else {
			//link text boxes through options (if possible)
			if option_count > 0 {
				create_textbox(option_link_id[option_pos]);	
			}
			
			instance_destroy();
		}
	}
	else {
		//instantly fill out the page
		draw_char = text_length[page];
	}
}


//draw the text box
draw_sprite_ext(sTextbox, image_index, textbox_x, textbox_y, textbox_scale, textbox_scale, 0, c_white, 1);

//display options
if draw_char == text_length[page] && page == page_count - 1 {
	//select the opttion
	option_pos += downKeyPressed - upKeyPressed;
	if option_pos > option_count - 1 {
		option_pos = 0;
	}
	if option_pos < 0 {
		option_pos = option_count - 1;
	}
	
	var _op_space = 48;
	var _op_board = 8;
	for (var op = 0; op < option_count; op++) {
		//the option box
		var _op_width = string_width(option[op]) + _op_board*2;
		draw_sprite_ext(sTextbox, image_index, textbox_x + 40, textbox_y - _op_space*option_count + _op_space*op, textbox_scale/1.5, textbox_scale/5, 0, c_white, 1);
		
		//draw the option pointer
		if option_pos == op {
			draw_triangle_color(textbox_x, textbox_y - _op_space*option_count + _op_space*op + 8, textbox_x, textbox_y - _op_space*option_count + _op_space*op + 24, textbox_x + 20, textbox_y  - _op_space*option_count + _op_space*op + 16, col, col, col, false);
			
		}
		
		//the option text
		draw_text(textbox_x + 40 + _op_board, textbox_y - _op_space*option_count + _op_space*op + 4, option[op]);
	}
}



//draw the text
var drawtext = string_copy(text[page], 1, draw_char);
draw_text_ext(textbox_x + border, textbox_y + border, drawtext, line_seperation, line_width);