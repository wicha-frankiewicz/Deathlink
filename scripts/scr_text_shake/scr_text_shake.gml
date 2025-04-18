
function scr_text_shake(_start, _end, _intensity){
	for (var c = _start; c <= _end; c++) {
		shake_text[c, page_count - 1] = true;	
		if _intensity >= 0 {
			shake_intensity[c, page_count - 1] = _intensity;
		}
		else {
			shake_intensity[c, page_count - 1] = random_range(_intensity, -0.01);
		}
	}
}