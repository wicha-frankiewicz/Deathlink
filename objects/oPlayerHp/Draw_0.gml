draw_set_font(fntMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);

draw_text(x - 48, y + 16, "HP:");

//1st square
if oPlayer_fighting.hp >= 1 {
	draw_rectangle_color(square_1_x_start, square_1_y_start, square_1_x_end, sqaure_1_y_end, col, col, col, col, false);
}
else if square_1_x_end > square_1_x_start {
	square_1_x_end--;
	draw_rectangle_color(square_1_x_start, square_1_y_start, square_1_x_end, sqaure_1_y_end, col, col, col, col, false);
}

//2nd square
if oPlayer_fighting.hp >= 2 {
	draw_rectangle_color(square_2_x_start, square_2_y_start, square_2_x_end, sqaure_2_y_end, col, col, col, col, false);
}
else if square_2_x_end > square_2_x_start {
	square_2_x_end--;
	draw_rectangle_color(square_2_x_start, square_2_y_start, square_2_x_end, sqaure_2_y_end, col, col, col, col, false);
}

//3rd square
if oPlayer_fighting.hp >= 3 {
	draw_rectangle_color(square_3_x_start, square_3_y_start, square_3_x_end, sqaure_3_y_end, col, col, col, col, false);
}
else if square_3_x_end > square_3_x_start {
	square_3_x_end--;
	draw_rectangle_color(square_3_x_start, square_3_y_start, square_3_x_end, sqaure_3_y_end, col, col, col, col, false);
}

//4th square
if oPlayer_fighting.hp >= 4 {
	draw_rectangle_color(square_4_x_start, square_4_y_start, square_4_x_end, sqaure_4_y_end, col, col, col, col, false);
}
else if square_4_x_end > square_4_x_start {
	square_4_x_end--;
	draw_rectangle_color(square_4_x_start, square_4_y_start, square_4_x_end, sqaure_4_y_end, col, col, col, col, false);
}

//5th square
if oPlayer_fighting.hp >= 5 {
	draw_rectangle_color(square_5_x_start, square_5_y_start, square_5_x_end, sqaure_5_y_end, col, col, col, col, false);
}
else if square_5_x_end > square_5_x_start {
	square_5_x_end--;
	draw_rectangle_color(square_5_x_start, square_5_y_start, square_5_x_end, sqaure_5_y_end, col, col, col, col, false);
}




sprite_index = -1;