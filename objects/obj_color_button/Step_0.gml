/// @description Insert description here
// You can write your code in this editor
if (keyboard_check_pressed(vk_enter)) {
    global.player_color_choosed = color_options[buttons[global.color_index].color_index];
	audio_stop_sound(platform_sound);
	audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);
	if (id == buttons[0]) {
		global.color_index++;
		if (global.color_index == 6) global.color_index = 0;
	}
}