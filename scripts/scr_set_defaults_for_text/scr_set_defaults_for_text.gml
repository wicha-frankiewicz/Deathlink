
function scr_set_defaults_for_text(){
	line_break_pos[0, page_count] = 999;
	line_break_num[page_count] = 0;
	line_break_offset[page_count] = 0;
	snd[page_count] = 0;
	
	//variables for every character
	for (var c = 0; c < 500; c++) {
		col_1[c, page_count] = c_white;
		col_2[c, page_count] = c_white;
		col_3[c, page_count] = c_white;
		col_4[c, page_count] = c_white;
		
		float_text[c, page_count] = 0;
		float_dir[c, page_count] = c*20;
		
		shake_text[c, page_count] = 0;
		shake_dir[c, page_count] = irandom(360);
		shake_timer[c, page_count] = irandom(2);
		shake_intensity[c, page_count] = random(1);
	}
}