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
		
		//setting individual characters and finding where the lines of text should break
		for (var c = 0; c < text_length[p]; c++) {
			var _char_pos = c+1; //because string indexing starts at 1
			
			//store individual characters in char array
			char[c, p] = string_char_at(text[p], _char_pos);
			
			//get current line width
			var _text_up_to_char = string_copy(text[p], 1, _char_pos);
			var _current_text_width = string_width(_text_up_to_char) - string_width(char[c, p]);
			
			//get the last free space
			if char[c, p] == " " {
				last_free_space = _char_pos + 1;	
			}
			
			//get the line breaks
			if _current_text_width - line_break_offset[p] > line_width {
				line_break_pos[line_break_num[p], p] = last_free_space;
				line_break_num[p]++;
				var _text_up_to_last_space = string_copy(text[p], 1, last_free_space);
				var _last_free_space_string = string_char_at(text[p], last_free_space);
				line_break_offset[p] = string_width(_text_up_to_last_space) - string_width(_last_free_space_string);
				
			}
			
		}
		//getting each character's coordinates
		for (var c = 0; c < text_length[p]; c++) {
			var _char_pos = c+1;
			var _txt_x = textbox_x + text_x_offset[p] + border;
			var _txt_y = textbox_y + border;
			
			//get current width of the line
			var _text_up_to_char = string_copy(text[p], 1, _char_pos);
			var _current_text_width = string_width(_text_up_to_char) - string_width(char[c, p]);
			var _txt_line = 0;
			
			//compensate for string breaks
			for (var lb = 0; lb < line_break_num[p]; lb++) {
				//if current looping character is after a line break
				if _char_pos >= line_break_pos[lb, p] {
					var _str_copy = string_copy(text[p], line_break_pos[lb, p], _char_pos - line_break_pos[lb, p]);
					_current_text_width = string_width(_str_copy);
					
					//record the line this character should be on
					_txt_line = lb + 1;
				}
			}
			
			//add to the x and y coords base on the new info
			char_x[c, p] = _txt_x + _current_text_width;
			char_y[c, p] = _txt_y + _txt_line*line_seperation;
			
		}
	}
	
	
}

//typing the text
if text_pause_timer <= 0 {
	if draw_char < text_length[page] {
		draw_char += text_speed;
		draw_char = clamp(draw_char, 0, text_length[page]);
		var _char_check = string_char_at(text[page], draw_char);
		if _char_check == "." {
			text_pause_timer = text_pause_frames;
		}
		else {
			//typing sound
			if sound_delay_timer <= 0 {
				sound_delay_timer = sound_delay_frames;	
				audio_sound_pitch(snd[page], random_range(0.8, 1.2));
				switch snd[page] {
					case 0:
						//interacting with object
						audio_play_sound(sndDialogueObject, 1, false, 0.5);
						break;
					//npc 1 (or any npc for now)
					case 1:
						switch(irandom_range(1, 3)) {
							case 1:
								audio_play_sound(sndDialogue_1, 1, false);
								break;
							case 2:
								audio_play_sound(sndDialogue_2, 1, false);
								break;
							case 3:
								audio_play_sound(sndDialogue_3, 1, false);
								break;
						}
						break;
				}
				
				
			}
			else {
				sound_delay_timer--;	
			}
		}
	}
}
else {
	text_pause_timer--;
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
		
		//shaky text
		var _shake_x = 0;
		var _shake_y = 0;
		if op_shake_intensity[op] != 0 {
			op_shake_timer[op]--;
			if op_shake_timer[op] <= 0 {
				op_shake_timer[op] = irandom_range(1, 2);
				op_shake_dir[op] = irandom(360);
			
			}
			_shake_x = lengthdir_x(op_shake_intensity[op], op_shake_dir[op]);
			_shake_y = lengthdir_y(op_shake_intensity[op], op_shake_dir[op]);
		}
		
		//the option text
		draw_text_color(textbox_x + 40 + _op_board + _shake_x, textbox_y - _op_space*option_count + _op_space*op + 4 + _shake_y, option[op], op_col[op], op_col[op], op_col[op], op_col[op], 1);
		draw_text_color(textbox_x + 40 + _op_board - _shake_x*3, textbox_y - _op_space*option_count + _op_space*op + 4 - _shake_y*3, option[op], op_col[op], op_col[op], op_col[op], op_col[op], 0.5);
	}
}



//draw the text
for (var c = 0; c < draw_char; c++) {
	//text VFX
	//floaty text
	var _float_y = 0;
	if float_text[c, page] == true {
		float_dir[c, page] -= 6;
		_float_y = dsin(float_dir[c, page])*4;
	}
	//shaky text
	var _shake_x = 0;
	var _shake_y = 0;
	if shake_text[c, page] == true {
		shake_timer[c, page]--;
		if shake_timer[c, page] <= 0 {
			shake_timer[c, page] = irandom_range(1, 2);
			shake_dir[c, page] = irandom(360);
			
		}
		_shake_x = lengthdir_x(shake_intensity[c, page], shake_dir[c, page]);
		_shake_y = lengthdir_y(shake_intensity[c, page], shake_dir[c, page]);
	}
	
	
	
	draw_text_color(char_x[c, page] + _shake_x, char_y[c, page] + _float_y + _shake_y, char[c, page], col_1[c, page], col_2[c, page], col_3[c, page], col_4[c, page], 1);
}