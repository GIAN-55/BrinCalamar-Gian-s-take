/// @description Insert description here
// You can write your code in this editor

if (!variable_global_exists("player_color_choosed")) {
    global.player_color_choosed = c_white;
}
if (!variable_global_exists("game_difficulty")) {
    global.game_difficulty = 1;
}
if (!variable_global_exists("best_score_acc")) {
    global.best_score_acc = [0, 0, 0, 0]; // Inicializa el Best Score Acc si no existe
}
if (!variable_global_exists("best_score_diff")) {
    global.best_score_diff = [0, 0, 0, 0]; // Inicializa el Best Score Diff si no existe
}
if (!variable_global_exists("gamemode_won")) {
    global.gamemode_won = 0;
}
if (!variable_global_exists("already_loaded")) {
    global.already_loaded = 0;
}


if (file_exists("save_data.ini") && !global.already_loaded) {
    ini_open(working_directory + "save_data.ini");

    // Cargar los valores del array `best_score_acc`
    for (var i = 0; i < array_length(global.best_score_acc); i++) {
        global.best_score_acc[i] = ini_read_real("BestScoreAcc", "Value" + string(i), 0);
    }

    // Cargar los valores del array `best_score_diff`
    for (var i = 0; i < array_length(global.best_score_diff); i++) {
        global.best_score_diff[i] = ini_read_real("BestScoreDiff", "Value" + string(i), 0);
    }

    // Cargar otras variables globales
    global.gamemode_won = ini_read_real("GameStats", "GamemodeWon", 0);
    global.player_color_choosed = ini_read_real("GameStats", "PlayerColorChoosed", c_white);
    global.game_difficulty = ini_read_real("GameStats", "GameDifficulty", 1);

    ini_close(); // Cierra el archivo
	global.already_loaded = 1;
}
