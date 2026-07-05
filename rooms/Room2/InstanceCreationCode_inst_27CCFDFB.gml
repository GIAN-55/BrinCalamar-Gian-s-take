button_text = "Salir";
button_action = function() {
	ini_open(working_directory + "save_data.ini"); // Abre o crea el archivo de guardado

	// Guardar los valores del array `best_score_acc`
	for (var i = 0; i < array_length(global.best_score_acc); i++) {
	    ini_write_real("BestScoreAcc", "Value" + string(i), global.best_score_acc[i]);
	}

	// Guardar los valores del array `best_score_diff`
	for (var i = 0; i < array_length(global.best_score_diff); i++) {
	    ini_write_real("BestScoreDiff", "Value" + string(i), global.best_score_diff[i]);
	}

	// Guardar otras variables globales
	ini_write_real("GameStats", "GamemodeWon", global.gamemode_won);
	ini_write_real("GameStats", "PlayerColorChoosed", global.player_color_choosed);
	ini_write_real("GameStats", "GameDifficulty", global.game_difficulty);

	ini_close();
	
    game_end(); // Salir del juego
};
