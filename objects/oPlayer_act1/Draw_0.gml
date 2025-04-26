
if image_index == 1 {
	draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, make_color_hsv(hue, 255, 255), image_alpha);
	draw_sprite_ext(sprite_index, image_index, pos_array[3, 0], pos_array[3, 1], 1, 1, 0, make_color_hsv(hue, 255, 255), 0.5);
	draw_sprite_ext(sprite_index, image_index, pos_array[6, 0], pos_array[6, 1], 1, 1, 0, make_color_hsv(hue, 255, 255), 0.5);
	draw_sprite_ext(sprite_index, image_index, pos_array[9, 0], pos_array[9, 1], 1, 1, 0, make_color_hsv(hue, 255, 255), 0.5);
	draw_sprite_ext(sprite_index, image_index, pos_array[12, 0], pos_array[12, 1], 1, 1, 0, make_color_hsv(hue, 255, 255), 0.5);
	draw_sprite_ext(sprite_index, image_index, pos_array[15, 0], pos_array[15, 1], 1, 1, 0, make_color_hsv(hue, 255, 255), 0.5);
}
else{
	draw_sprite(sprite_index, image_index, x, y);
}
