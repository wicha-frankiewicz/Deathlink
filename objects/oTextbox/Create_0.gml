textbox_scale = 2;

textbox_width = 348*textbox_scale;
textbox_height = 100*textbox_scale;
border = 20;
line_seperation = 50;
line_width = textbox_width - border*2;

page = 0;
page_count = 0;
text[0] = "";
text_length[0] = string_length(text[0]);

char[0, 0] = "";
char_x[0, 0] = "";
char_y[0, 0] = "";

draw_char = 0;
text_speed = 1;

//options
option[0] = "";
option_link_id[0] = -1;
option_pos = 0
option_count = 0;

setup = false;

col = c_white;
r_intensity = 0;
highlight = make_color_rgb(r_intensity, 255, 0);

frame = 0;

//effects
scr_set_defaults_for_text();
last_free_space = 0;

//sound
sound_delay_frames = 4;
sound_delay_timer = 0;

//pause timer
text_pause_timer = 0;
text_pause_frames = 15;
