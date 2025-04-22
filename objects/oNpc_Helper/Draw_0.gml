/// @description Sprite animation

image_index_offset = round(4*sin(animation_frame/(20*pi)));
animation_frame++;

image_index = base_image_index + image_index_offset;

//show_debug_message(image_index_offset);

if text_id == "npc helper dead" {
	mask_index = -1;
	sprite_index = noone;
	draw_sprite_ext(sNpcHelper_Popped, image_index, x, y, image_instance_xscale, image_instance_yscale, 0, c_white, 1);
	move_type = 0;
}
else {
	draw_self();
}