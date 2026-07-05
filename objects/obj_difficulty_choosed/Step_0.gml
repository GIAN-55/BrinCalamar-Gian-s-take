/// @description Actualizar el selector de dificultad
// Navegar entre las opciones con las teclas izquierda y derecha
if (keyboard_check_pressed(vk_left)) {
    global.game_difficulty = (global.game_difficulty - 1 + array_length(difficulty_options)) % array_length(difficulty_options);
	audio_stop_sound(platform_sound);
	audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);
}
if (keyboard_check_pressed(vk_right)) {
    global.game_difficulty = (global.game_difficulty + 1) % array_length(difficulty_options);
	audio_stop_sound(platform_sound);
	audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);
}

if (mouse_check_button_pressed(mb_left)) {
    if (mouse_x < room_width / 4 && mouse_y > room_height / 2-32) { // Condición para la izquierda
        global.game_difficulty = (global.game_difficulty - 1 + array_length(difficulty_options)) % array_length(difficulty_options);
		audio_stop_sound(platform_sound);
		audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);
	} else if (mouse_x > room_width*3 / 4 && mouse_y > room_height / 2-32) { // Condición para la derecha
        global.game_difficulty = (global.game_difficulty + 1) % array_length(difficulty_options);
		audio_stop_sound(platform_sound);
		audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);
	}
}


// Mostrar el texto con la fuente "menu" y el formato <   NORMAL   >
option_text = "<   " + difficulty_options[global.game_difficulty] + "   >";
