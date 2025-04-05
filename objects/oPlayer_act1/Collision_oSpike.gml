if oAct_1_UI.level_type == 0 {
	oAct_1_UI.level_type = 1;
	oAct_1_UI.level = 1;
	room_goto(rAct_1_room_1b);
}
else {
	oAct_1_UI.level++;
	room_goto_next();
}