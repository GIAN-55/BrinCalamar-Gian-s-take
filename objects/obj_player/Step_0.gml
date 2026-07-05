
if (!game_won)
{ 
	// Al mantener pulsado
	if (keyboard_check(vk_down))
	{
		if(animation_done == 0)
		{
			image_speed = 1;
	
			sprite_index = sprite_player_animation;
			image_blend = global.player_color_choosed;
			image_index = 0;
	
			animation_done = 1;
		}

		if(image_index >= image_number-1)
		{
			time_elapsed = time_elapsed + delta_time / 1000000;
	
			sprite_index = sprite_player_charged;
			image_index = 0;
	
			progress = clamp(time_elapsed / time_duration, 0, 1);
			var red_component   = (global.player_color_choosed >> 16) & 255; // Extrae el componente rojo
			var green_component = (global.player_color_choosed >> 8) & 255;  // Extrae el componente verde
			var blue_component  = global.player_color_choosed & 255;         // Extrae el componente azul
		
			if (global.player_color_choosed != c_white)
			{
				image_blend = make_color_rgb((255 - red_component) * progress, green_component * (1 - progress), blue_component * (1 - progress));
			}
			else
			{
				image_blend = make_color_rgb(red_component, green_component * (1 - progress), blue_component * (1 - progress));
			}
		
			if (jump_force >= -20)
			{
				jump_force -= 1
			}
		}
	}

	// Al soltar
	if (keyboard_check_released(vk_down)) {
	    animation_done = 0;
	    image_blend = global.player_color_choosed;
	    time_elapsed = 0;
	
	    sprite_index = sprite_player;
	    image_index = 0;
	
	
		// Si está sobre una plataforma, salta
	    if (place_meeting(x, y + 1, obj_platform))
		{
			audio_play_sound(jump_sound, 0, 0, 0.5, undefined, 1.0);
	        vertical_speed = jump_force;
	    }
		if (place_meeting(x, y + 1, obj_platform_ice))
		{
			audio_play_sound(jump_sound, 0, 0, 0.5, undefined, 1.0);
	        vertical_speed = jump_force;
	    }
	}

	// Aplicar movimiento vertical
	y += vertical_speed;
}
else
{
	vertical_speed = 0;
	horizontal_speed = 0;
	image_alpha = 0;
}

if (!place_meeting(x, y + 1, obj_platform) && !place_meeting(x, y + 1, obj_platform_ice)) // Si no hay plataforma abajo
{
    if (vertical_speed < 20)
	{
		vertical_speed += gravity_local; // Aplicar gravedad
	}
    jump_force = -1;
    is_jumping = 1;
}
else if ((place_meeting(x, y - 1, obj_platform) || place_meeting(x, y - 1, obj_platform_ice)) && vertical_speed < 0)
{
}
else
{
    while (place_meeting(x, y, obj_platform)) {
        y -= 1; // Ajustar para que el jugador quede justo encima
    }
	while (place_meeting(x, y, obj_platform_ice)) {
        y -= 1; // Ajustar para que el jugador quede justo encima
    }

    vertical_speed = 0; // Detener el movimiento vertical
    is_jumping = 0; // El jugador ya no está saltando
	
	var platform = instance_place(x, y, obj_platform); 
	if (place_meeting(x, y, obj_platform_ice)) {
		platform = instance_place(x, y, obj_platform_ice); 
	}

    if (platform != noone) {
        var already_in_row = false;
        
        // Verificar si esta plataforma está en la misma fila que alguna ya visitada
        for (var i = 0; i < array_length(visited_platforms); i++)
		{
            var visited_platform = visited_platforms[i];
            if (abs(visited_platform.y - platform.y) <= 1)
			{
                already_in_row = true;
                break;
            }
        }
        // Solo sumar puntos si no está en la misma fila
        if (!already_in_row)
		{
			audio_play_sound(platform_sound, 0, 0, 1, undefined, 1.0);
            score += 100;
			array_push(visited_platforms, platform);
        }
    }
}

// Si está sobre el hielo y no se mueve horizontalmente, aplica un ligero deslizamiento
if (place_meeting(x, y + 1, obj_platform_ice)) {
   // Si está sobre el hielo y no se mueve horizontalmente, aplica un ligero deslizamiento
    if (!keyboard_check(vk_left) && !keyboard_check(vk_right)) {
        if (horizontal_speed > 0) {
            horizontal_speed -= 0.1; // Reduce velocidad hacia la derecha
        } else if (horizontal_speed < 0) {
            horizontal_speed += 0.1; // Reduce velocidad hacia la izquierda
        }

        // Si la velocidad es casi 0, detener completamente
        if (abs(horizontal_speed) < 0.1) {
            horizontal_speed = 0;
        }
    }
	else
	{
	    if (keyboard_check(vk_right)) {
	        horizontal_speed = 4;
			if (jump_force > -2) {
				jump_force -= 0.5;
			}
	    } else if (keyboard_check(vk_left)) {
	        horizontal_speed = -4;
			if (jump_force > -2) {
				jump_force -= 0.5;
			}
	    } else {
	        horizontal_speed = 0;
			jump_force = -1;
	    }
	}
} else {
    // Si no está sobre hielo, movimiento normal
    if (is_jumping) {
        if (keyboard_check(vk_right)) {
            horizontal_speed = 4;
        } else if (keyboard_check(vk_left)) {
            horizontal_speed = -4;
        } else {
            horizontal_speed = 0;
        }
    } else
	{
		horizontal_speed = 0;
	}
}
// Aplicar movimiento horizontal
x += horizontal_speed;

if (x <= 1) {
    x = 1; // No dejar que salga por el borde izquierdo
}
if (x > room_width - sprite_width) {
    x = room_width - sprite_width; // No dejar que salga por el borde derecho
}

if (y >= 780)
{
	with (obj_platform) {
		y -= 20; // Ajusta la velocidad de desplazamiento de las plataformas
	}
	with (obj_spike) {
		y -= 20;
	}
	with (obj_platform_ice) {
		y -= 20;
	}
	score -= 5;
}

if (y < room_height * 0.6)
{
	with (obj_platform)
	{
		y += 5;
	}
	with (obj_spike) {
		y += 5;
	}
	with (obj_platform_ice) {
		y += 5;
	}
}

// Detectar colisión con un spike
if (place_meeting(x, y-32, obj_spike))
{
    y += 10;
    vertical_speed = 0;
}
if ((collision_rectangle(x, y, x + sprite_width - 16, y + sprite_height, obj_spike, false, true)) && !is_dead)
{
	if (global.best_score_acc[global.game_difficulty] > global.best_score_diff[global.game_difficulty])
	{
		global.best_score_diff[global.game_difficulty] = global.best_score_acc[global.game_difficulty];
	}
	audio_play_sound(lose_sound, 0, 0, 1, undefined, 1.0);
	effect_create_above(ef_firework, x, y, 10, c_white);
	image_alpha = 0
	is_dead = true; 
	alarm[0] = room_speed * 0.8
}

// Comprobar la puntuación para ganar el juego
if (score >= min(score_thousand, 4999) && score < 5000)
{
	audio_play_sound(thousand_sound, 0, 0, 0.5, undefined, 1.0); score_thousand += 1000;
}
else if (score >= game_win_score)
{
	audio_play_sound(win_music, 0, 1, 0.0, undefined, 1.0);
	game_won = true; 
} else if (score < 0) {
	score = 0;
}
if (score > global.best_score_acc[global.game_difficulty])
{
	global.best_score_acc[global.game_difficulty] = score;
}