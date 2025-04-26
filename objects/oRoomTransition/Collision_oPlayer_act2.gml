oPlayer_act2.sprite_index = noone;

var transition = instance_create_depth(0, 0, -999, oSceneTransition);
transition.destination_room = destination_room;
transition.fade_in_frames = 10;
transition.black_frames = 6;
transition.fade_out_frames = 10;

oPlayer_act2.x += destination_x_offset;
oPlayer_act2.y += destination_y_offset;
oPlayer_act2.spawn_x = oPlayer_act2.x;
oPlayer_act2.spawn_y = oPlayer_act2.y;

