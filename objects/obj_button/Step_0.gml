/// @description Insert description here
// You can write your code in this editor
// Comprobar si el ratón está sobre el botón

if (point_in_rectangle(mouse_x, mouse_y, x, y, x + sprite_width, y + sprite_height)) {
    is_hovered = true;
    if (mouse_check_button_pressed(mb_left)) {
		audio_stop_sound(button_sound);
		audio_play_sound(button_sound, 0, 0, 1, undefined, 1.0);
        button_action();
    }
} else {
    is_hovered = false;
}

with(inst_58A18FF5) {
	if (keyboard_check_pressed(vk_down)) {
		is_hovered = true;
		volver_pressed = true;
	}
	if (volver_pressed)
	{
		is_hovered = true;
		if (keyboard_check_pressed(vk_enter)) {
			audio_stop_sound(button_sound);
			audio_play_sound(button_sound, 0, 0, 1, undefined, 1.0);
	        button_action();
		}
	}
}