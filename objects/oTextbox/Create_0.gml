textbox_width = camera_get_view_width(view_camera[0])/1.5;
textbox_height = camera_get_view_height(view_camera[0])/5;
border = 20;
line_seperation = 50;
line_width = textbox_width - border*2;

page = 0;
page_count = 0;
text[0] = "...";
text[1] = "I've been really struggling lately";
text[2] = "I'm not sure what the point in trying is anymore";
text_length = string_length(text[0]);
draw_char = 0;
text_speed = 1;

setup = false;
