
function scr_text(_text){
	scr_set_defaults_for_text();
	text[page_count] = _text;
	
	if argument_count > 1 {
		snd[page_count] = argument[1];
	}
	
	page_count++;
	
	
}