/// @description Sprite animation

if sprite_index == noone {
	draw_sprite(sBloodPool, image_index, x, y);
}
else {

	if image_index == 0 && text_id = "npc 1 killed" {
		sprite_index = sNpcCryingChild_CryingBlood;	
	}

	if (image_index == 0 || image_index == 5) && !animation_paused {
		animation_paused = true;
		animation_pause_timer = animation_pause_frames;	
		animation_frame = 0;
	}

	if animation_pause_timer <= 0 {
		animation_paused = false;
		//play animation loop at 6fps
		if (animation_frame % 10) == 0 {
			image_index = (image_index + 1) % image_number;
		}
	}
	//if the npc is "saved" we want them to stop cying
	else if !(text_id == "npc 1 saved" && image_index == 0){
		animation_pause_timer--;	
	}

	animation_frame++;

	draw_self();
}


