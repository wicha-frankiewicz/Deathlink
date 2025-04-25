/// @description Insert description here
// You can write your code in this editor
r_intensity = 128*sin(frames/50)*sin(frames/50) + 127;
frames++;

col = make_color_rgb(r_intensity, 0, 0);

if instance_exists(oPlayer_act2) {
	instance_destroy(oPlayer_act2);	
}
