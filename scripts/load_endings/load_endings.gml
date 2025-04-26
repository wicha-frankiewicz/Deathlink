
function load_endings() {
	
	if file_exists("endings.txt") {
		var file = file_text_open_read("endings.txt");

        global.suicide_ending_found = bool(int64(file_text_read_string(file)));
        file_text_readln(file);
		
		global.hero_ending_found = bool(int64(file_text_read_string(file)));
        file_text_readln(file);
		
		global.freedom_ending_found = bool(int64(file_text_read_string(file)));
        file_text_readln(file);
		
		global.police_ending_found = bool(int64(file_text_read_string(file)));
        file_text_readln(file);
		
		global.genocide_ending_found = bool(int64(file_text_read_string(file)));
        file_text_readln(file);
		
		global.ignorance_ending_found = bool(int64(file_text_read_string(file))); 
        file_text_readln(file);
		
		global.endings_found = int64(file_text_read_string(file));
        file_text_readln(file);
	}
	else {
		var file = file_text_open_write("endings.txt");

	    file_text_write_string(file, false);
	    file_text_writeln(file);
	
		file_text_write_string(file, false);
	    file_text_writeln(file);

	    file_text_write_string(file, false);
	    file_text_writeln(file);
	
		file_text_write_string(file, false);
	    file_text_writeln(file);
	
		file_text_write_string(file, false);
	    file_text_writeln(file);
	
		file_text_write_string(file, false);
	    file_text_writeln(file);
	
		file_text_write_string(file, false);
	    file_text_writeln(file);

	    file_text_close(file);
		
		global.suicide_ending_found = false;
		global.hero_ending_found = false;
		global.freedom_ending_found = false;
		global.police_ending_found = false;
		global.genocide_ending_found = false;
		global.ignorance_ending_found = false;
		global.endings_found = 0;
	}
	
}