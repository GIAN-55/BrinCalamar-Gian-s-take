animation_done = 0;
time_elapsed = 0;
time_duration = 1.5;
vertical_speed = 0;
gravity_local = 0.5;
jump_force = -1;
horizontal_speed = 0;
camera_y = 0;
is_jumping = 0;
visited_platforms = [];
is_dead = false;
game_won = false;
score_thousand = 1000;
playing_gg = false;

function array_contains(arr, value) {
    for (var i = 0; i < array_length(arr); i++) {
        if (arr[i] == value) {
            return true;
        }
    }
    return false;
}

image_blend = global.player_color_choosed;

if (global.game_difficulty == 3) 
{
	game_win_score = 15000;
}
else
{
	game_win_score = 5000;
}