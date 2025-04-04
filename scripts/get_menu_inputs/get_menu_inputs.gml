// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function get_menu_inputs(){
	upKeyPressed = keyboard_check_pressed(vk_up);
	downKeyPressed = keyboard_check_pressed(vk_down);
	leftKeyPressed = keyboard_check_pressed(vk_left);
	rightKeyPressed = keyboard_check_pressed(vk_right);
	
	spaceKeyPressed = keyboard_check_pressed(vk_space);
	escKeyPressed = keyboard_check_pressed(vk_escape);
	
	//fullscreen toggle button
	//not yet implemented
	f4KeyPressed = keyboard_check_pressed(vk_f4);
}