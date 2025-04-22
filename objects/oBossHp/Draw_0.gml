draw_set_font(fntMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);

draw_text(x - 80, y + 16, "Boss:");

if oNpc_Engineer_Boss.hp > 0 {
	draw_rectangle_color(x, y + 8, x + oNpc_Engineer_Boss.hp*35, y + 24, col, col, col, col, false);
}




sprite_index = -1;