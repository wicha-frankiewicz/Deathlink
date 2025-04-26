
function save_endings(ending){
	
	load_endings();
	
	switch(ending) {
		case "suicide": 
			if !global.suicide_ending_found {
				global.endings_found++;	
			}
			global.suicide_ending_found = true;	
			break;
		case "hero": 
			if !global.hero_ending_found {
				global.endings_found++;	
			}
			global.hero_ending_found = true;
			break;
		case "freedom":
			if !global.freedom_ending_found {
				global.endings_found++;	
			}
			global.freedom_ending_found = true;
			break;
		case "police":
			if !global.police_ending_found {
				global.endings_found++;	
			}
			global.police_ending_found = true;
			break;
		case "genocide":
			if !global.genocide_ending_found {
				global.endings_found++;	
			}
			global.genocide_ending_found = true;
			break;
		case "ignorance is bliss":
			if !global.ignorance_ending_found {
				global.endings_found++;	
			}
			global.ignorance_ending_found = true;
			break;
	}
	
	
	var file = file_text_open_write("endings.txt");

    file_text_write_string(file, global.suicide_ending_found);
    file_text_writeln(file);
	
	file_text_write_string(file, global.hero_ending_found);
    file_text_writeln(file);

    file_text_write_string(file, global.freedom_ending_found);
    file_text_writeln(file);
	
	file_text_write_string(file, global.police_ending_found);
    file_text_writeln(file);
	
	file_text_write_string(file, global.genocide_ending_found);
    file_text_writeln(file);
	
	file_text_write_string(file, global.ignorance_ending_found);
    file_text_writeln(file);
	
	file_text_write_string(file, global.endings_found);
    file_text_writeln(file);

    file_text_close(file);
	
}