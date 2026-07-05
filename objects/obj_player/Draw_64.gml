/// @description Insert description here
// You can write your code in this editor

draw_set_color(c_white);
draw_set_font(fnt_score); // Asegúrate de tener una fuente asignada
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Dibujar el texto en las posiciones especificadas
draw_text(5, 10, "Record: " + string(global.best_score_diff[global.game_difficulty])); // Mejor puntaje
draw_text(5, 30, "Puntaje: " + string(score)); // Puntaje actual

if (game_won)
{	
	audio_stop_sound(play_music);
	if (!playing_gg) {
		audio_play_sound(win_music, 0, 0, 0.6, undefined, 1.0);
		global.gamemode_won += global.game_difficulty;
		playing_gg = true;
	}
	
	
	if (global.game_difficulty == 3) {
		draw_set_halign(fa_center);
	    draw_set_valign(fa_middle); // Opcional para centrar verticalmente (si es necesario)

	    // Dibujar el texto centrado
	    draw_text(room_width / 2, room_height / 2, "ENHORABUENA!\nHas superado todo lo que tiene para ofrecer este minijuego :)\nPresiona 'E' para volver al inicio.");
	}
	else if (global.game_difficulty != 3 && global.gamemode_won >= 4) {
		draw_set_halign(fa_center);
	    draw_set_valign(fa_middle); // Opcional para centrar verticalmente (si es necesario)

	    // Dibujar el texto centrado
	    draw_text(room_width / 2, room_height / 2, "Has ganado!\nHas desbloqueado el modo infinito (Hasta 15000 puntos). \nSeleccionalo desde el menu de personalizacion!\nPresiona 'E' para volver al inicio.");
	}
	else
	{
		draw_set_halign(fa_center);
	    draw_set_valign(fa_middle); // Opcional para centrar verticalmente (si es necesario)

	    // Dibujar el texto centrado
	    draw_text(room_width / 2, room_height / 2, "Has ganado!\nPresiona 'E' para volver al inicio.");
	}

}