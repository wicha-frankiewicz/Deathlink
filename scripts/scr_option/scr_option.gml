
function scr_option(_option, _link_id){
	option[option_count] = _option;
	option_link_id[option_count] = _link_id;
	
	//vfx for options
	op_col[option_count] = c_white;
	op_shake_intensity[option_count] = 0;
	op_shake_timer[option_count] = irandom_range(1, 3);
	op_shake_dir[option_count] = irandom(360);
	
	option_count++;
}