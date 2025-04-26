depth = 10;

if instance_exists(oMenu) {
	exit;	
}

//boss is hit
if place_meeting(x, y, oPlayer_attack) && oPlayer_attack.attacking && invincibility_timer <= 0 && image_alpha == 1 && hp > 0 {
	invincibility_timer = invincibility_frames;
	hp -= 1;
}
else {
	invincibility_timer--;	
}