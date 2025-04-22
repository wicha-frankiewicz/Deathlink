

if alpha < 1 && black_timer == 0 {
	alpha += (1/fade_in_frames);
}
else if alpha == 1 && black_timer < black_frames {
	black_timer++;	
	if black_timer == black_frames/2 && destination_room != noone {
		room_goto(destination_room);
	}
}
else if alpha > 0 && black_timer >= black_frames-1 {
	alpha -= (1/fade_out_frames);
}
else {
	instance_destroy();	
}
