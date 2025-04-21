switch (dir){
	case "east":
		portal_activated = global.east_portal_activated;
		break;
	case "west":
		portal_activated = global.west_portal_activated;
		break;
	case "north":
		portal_activated = global.north_portal_activated;
		break;
}

if portal_activated {
	text_id = "portal";
}
else {
	text_id = "portal activate";
}

if portal_activated {
	sprite_index = sPortalActivated;
	image_index_offset = round(3*sin(animation_frame/(20*pi)));
	animation_frame++;

	image_index = base_image_index + image_index_offset;
}
else {
	image_index = 0;
}	

draw_self();

