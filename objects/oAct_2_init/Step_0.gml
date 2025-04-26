

init_globals_act_2();

if instance_exists(oPlayer_act1) {
	instance_destroy(oPlayer_act2);	
}

if instance_exists(oAct_1_UI) {
	instance_destroy(oAct_1_UI);	
}

if instance_exists(oCameraBorderLeft) {
	instance_destroy(oCameraBorderLeft)	
}

if instance_exists(oCameraBorderRight) {
	instance_destroy(oCameraBorderRight)	
}

if instance_exists(oCameraBorderUp) {
	instance_destroy(oCameraBorderUp)	
}

draw_set_font(fntSmall);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);


var transition = instance_create_depth(0, 0, -999, oSceneTransition);
transition.destination_room = rAct_2_room_1;

