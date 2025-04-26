
function get_player_inputs(){
	//direction inputs
	rightKey = clamp(keyboard_check(vk_right) + keyboard_check(ord("D")), 0, 1);
	leftKey = clamp(keyboard_check(vk_left) + keyboard_check(ord("A")), 0, 1);
	downKey = clamp(keyboard_check(vk_down) + keyboard_check(ord("S")), 0, 1);
	//jump inputs
	jumpKey = clamp(keyboard_check(vk_up) + keyboard_check(ord("W")), 0, 1);
	jumpKeyPressed = clamp(keyboard_check_pressed(vk_up) + keyboard_check_pressed(ord("W")), 0, 1);
	
	upKey = jumpKey; //just so we can use "upKey" in our code as well
	
	rKeyPressed = keyboard_check_pressed(ord("R"));
	
	//For act II specifically
	spaceKeyPressed = keyboard_check_pressed(vk_space); //npc interactions
	shiftKeyPressed = keyboard_check(vk_shift); //sprintings
}