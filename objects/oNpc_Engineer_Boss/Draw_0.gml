/// @description Insert description here
// You can write your code in this editor

if !global.npc_engineer_fight_won {
	animation_frame++;
	if (animation_frame % 10) == 0 {
		image_index = (image_index + 1) % image_number;
	}
}
else {
	sprite_index = sNpcEngineer;	
}

if hp > 0 && invincibility_timer <= 0 {
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, angle, c_white, image_alpha);
}
else if hp > 0{
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, angle, c_red, image_alpha);
}
else {
	frame++;
	if frame % 10 == 0 {
		image_alpha = 0.25;	
	}
	else if (frame + 5) % 10 == 0 {
		image_alpha = 1;	
	}
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, angle, c_red, image_alpha);
}


if hp > 27 {
	frame++;
	if sin(frame/5) > 0 {
		text_alpha = 1;	
	}
	else {
		text_alpha = 0;	
	}
	draw_text_color(650, 680, "Spacebar To Attack!!!", c_white, c_white, c_white, c_white, text_alpha);	
}

