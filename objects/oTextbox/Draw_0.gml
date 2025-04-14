var textbox_x = camera_get_view_x(view_camera[0]) + textbox_width/2;
var textbox_y = camera_get_view_y(view_camera[0]);

get_player_inputs();

if !setup {
	setup = true;
	
	draw_set_font(fntSmall);
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
	
	//loop through pages
	page_count = array_length(text);
	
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
			instance_destroy();
		}
	}
	else {
		//instantly fill out the page
		draw_char = text_length[page];
	}
}

//draw the text box
draw_sprite_ext(sTextbox, image_index, textbox_x + text_x_offset[page], textbox_y, 1, 1, 0, c_white, 1);

//draw the text
var drawtext = string_copy(text[page], 1, draw_char);
draw_text_ext(textbox_x + text_x_offset[page] + border, textbox_y + border, drawtext, line_seperation, line_width);