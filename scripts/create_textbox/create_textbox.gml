
function create_textbox(_text_id){
	with instance_create_depth(0, 0, -9999, oTextbox) {
		scr_game_text(_text_id);
	}
}