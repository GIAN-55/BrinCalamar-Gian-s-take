/// @description Insert description here
// You can write your code in this editor

global.player_color_choosed = color_options[color_index];
global.color_index = color_index-1;
if (color_index == 0) global.color_index = color_index;

audio_stop_sound(platform_sound);
audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);