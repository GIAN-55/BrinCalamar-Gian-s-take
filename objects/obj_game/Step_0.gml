prev_platform = platforms[array_length(platforms) - 1];

// Genera la siguiente plataforma
if (obj_player.y < prev_platform.y) 
{	
	for (var j = 0; j < max(3 - floor(score / platform_generation_decrease),1); j++)
	{
		obj_game.generate_platforms();
		show_debug_message("Generada la plataforma, y: " + string(prev_platform.y));
	}
}

if (keyboard_check_pressed(ord("R"))) {
    if (global.best_score_acc[global.game_difficulty] > global.best_score_diff[global.game_difficulty]) {
        global.best_score_diff[global.game_difficulty] = global.best_score_acc[global.game_difficulty];
    }
    
    // Eliminar todas las instancias de la Room 1
    with (Room1) {
        instance_destroy();
    }
    room_goto(Room1); // Ir a la Room 1
}

// Reinicio completo con "E"
if (keyboard_check_pressed(ord("E"))) {
	if (global.best_score_acc[global.game_difficulty] > global.best_score_diff[global.game_difficulty]) {
        global.best_score_diff[global.game_difficulty] = global.best_score_acc[global.game_difficulty];
    }
    global.best_score_acc = [0, 0, 0, 0];
    
    // Eliminar todas las instancias en todas las rooms y reiniciar el juego
    with (all) {
        instance_destroy();
    }
    game_restart(); // Reinicia todo el juego
}