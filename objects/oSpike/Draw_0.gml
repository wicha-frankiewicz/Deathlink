if oAct_1_UI.level_type == 1 && !create_ghost {
	col = make_color_hsv(oPlayer_act1.hue, 255, 255);
}


switch(orientation) {
	case 90:
		draw_triangle_color(x-1, y-1, x-1, y-33, x+31, y-17, col, col, col, false);
		break;
	case 180:
		draw_triangle_color(x-1, y-33, x+15, y-1, x+31, y-33, col, col, col, false);
		break;
	case 270:
		draw_triangle_color(x+31, y+1, x+31, y-33, x-1, y-17, col, col, col, false);
		break;
	//no orientation
	default:
		draw_triangle_color(x-1, y-1, x+14, y-33, x+31, y-1, col, col, col, false);
		break;
}


//draw hitbox
//draw_rectangle_color(bbox_left, bbox_top, bbox_right, bbox_bottom, c_red, c_red, c_red, c_red, true)