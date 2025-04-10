if image_index == 1 {
	draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, make_color_hsv(oPlayer_act1.hue, 255, 255), 0.5);
}
else{
	draw_sprite(sprite_index, image_index, x, y);
}