/// @description Sprite animation

image_index_offset = round(4*sin(animation_frame/(20*pi)));
animation_frame++;

image_index = base_image_index + image_index_offset;

//show_debug_message(image_index_offset);

draw_self();