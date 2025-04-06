

switch(orientation) {
	case 90:
		draw_triangle_color(x, y, x, y-32, x+32, y-16, col, col, col, false);
		break;
	case 180:
		draw_triangle_color(x-1, y-33, x+15, y-1, x+31, y-33, col, col, col, false);
		break;
	case 270:
		draw_triangle_color(x+32, y, x+32, y-32, x, y-16, col, col, col, false);
		break;
	//no orientation
	default:
		draw_triangle_color(x, y, x+16, y-32, x+32, y, col, col, col, false);
		break;
}


//draw hitbox
//draw_rectangle_color(bbox_left, bbox_top, bbox_right, bbox_bottom, c_red, c_red, c_red, c_red, true)