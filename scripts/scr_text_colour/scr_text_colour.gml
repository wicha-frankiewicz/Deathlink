
function scr_text_colour(_start, _end, _col_1, _col_2, _col_3, _col_4){
	for (var c = _start; c <= _end; c++) {
		col_1[c, page_count - 1] = _col_1;
		col_2[c, page_count - 1] = _col_2;
		col_3[c, page_count - 1] = _col_3;
		col_4[c, page_count - 1] = _col_4;
	}
}