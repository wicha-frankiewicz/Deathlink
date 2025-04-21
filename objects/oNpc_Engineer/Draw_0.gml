/// @description Sprite animation

switch (sprite_index) {
	case sNpcEngineer:
		if instance_exists(oTextbox) && oPlayer_act2.interacting_with == text_id {
			if oTextbox.draw_char != string_length(oTextbox.text[oTextbox.page]) {
				animation_frame++;
				if (animation_frame % 10) == 0 {
					image_index = (image_index + 1) % image_number;
				}
			}
			else if image_index == 1 {
				animation_frame++;
				if (animation_frame % 10) == 0 {
					image_index = (image_index + 1) % image_number;
				}
			}
		}
		else {
			image_index = 0;	
		}
		break;
		
	case sNpcEngineer_Walking:
	case sNpcEngineer_Manic:
	case sNpcEngineer_Manic_Walking:
		animation_frame++;
		if (animation_frame % 10) == 0 {
			image_index = (image_index + 1) % image_number;
		}
		break;
		
}




draw_self();



