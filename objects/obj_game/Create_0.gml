/// @description Insert description here
// You can write your code in this editor

score = 0;
audio_stop_sound(menu_music);
audio_stop_sound(play_music);
audio_play_sound(play_music, 0, 1, 0.75, undefined, 1.0);

randomize();
platforms = [];
platform_length = 8;
platform_width = 32;   // El ancho de cada plataforma
platform_height = 32;  // La altura de cada plataforma
min_y_position = room_height - 12*32;
platform_generated = false;

if (global.game_difficulty == 1)
{
	x_max_increase = 750;
	x_min_increase = 1000;
	y_min_increase = 500 * 16;
	y_max_increase = 1500 * 16;
	ymax = 900;
	ice_score = 1500;
	spikes_score = 2000;
	platform_generation_decrease = 1000;
}
else if (global.game_difficulty == 0) // FACIL
{
	x_max_increase = 1000;
	x_min_increase = 1250;
	y_min_increase = 500 * 8;
	y_max_increase = 1500 * 16;
	ymax = 900;
	ice_score = 2000;
	spikes_score = 3000;
	platform_generation_decrease = 1500;
}
else if (global.game_difficulty == 2) // DIFICIL
{
	x_max_increase = 500;
	x_min_increase = 750;
	y_min_increase = 250 * 16;
	y_max_increase = 1000 * 16;
	ymax = 920;
	ice_score = 2500;
	spikes_score = 100;
	platform_generation_decrease = 750;
}
else if (global.game_difficulty == 3) // INFINITO
{
	x_max_increase = 500;
	x_min_increase = 750;
	y_min_increase = 500 * 16;
	y_max_increase = 1000 * 16;
	ymax = 960;
	ice_score = 3000;
	spikes_score = 1000;
	platform_generation_decrease = 1250;
}

var start_x = irandom_range(32, room_width - platform_length * platform_width - 32);
	
// Generar una posición aleatoria en Y, asegurándonos de que esté separada de la anterior plataforma
var start_y = floor(random_range(room_height * 0.25, min_y_position) / 32) * 32;
show_debug_message("Valor inicial de start_y: " + string(start_y));

// Crear las plataformas de 6 bloques conectados en fila
for (var j = 0; j < platform_length; j++)
{
	// Crear la instancia de obj_platform con un desplazamiento en X por cada bloque
	var block = instance_create_layer(start_x + j * platform_width, start_y, "Platforms", obj_platform);
		
	array_push(platforms, block);
}

prev_platform = platforms[0];
score_thousand = 1000;

// Función para generar plataformas
function generate_platforms() {
    randomize();
	var spike_count = 0;
	
	// Largo variable según el puntaje
	var max_length = max(3, 8 - floor(score / x_max_increase));
	var min_length = max(1, 4 - floor(score / x_min_increase));
	platform_length = random_range(min_length, max_length + 1);

	// La plataforma con todo su ancho debe entrar dentro del room, no salir
	var start_x = irandom_range(16, room_width - platform_length * platform_width - 16);
	
	// La plataforma debe tener una distancia mayor a min_offset con la anterior y menor a max_offset
	var min_offset = min(100 + floor(score / y_min_increase) * 16, 400);
	var max_offset = min(600 + floor(score / y_max_increase) * 16, ymax);
	var start_y = random_range(-550, 0); 
	
	while ((abs(start_y - prev_platform.y) <= min_offset || abs(start_y - prev_platform.y) >= max_offset) && prev_platform.y > start_y)
	{
	    start_y = random_range(-550, 0); // Generar de nuevo si fuera necesario
		show_debug_message("start_y: " + string(start_y)+ ", min: " + string(min_offset) + ", max: " + string(max_offset) + "prev_y: " + string(prev_platform.y));
	}

    // Crear las plataformas de bloques conectados en fila
	var type = obj_platform
	// Solo empieza a considerar plataformas de hielo a partir de 1500 puntos
	if (score > ice_score) {
	    // Calcula la probabilidad actual de plataformas de hielo
	    var ice_probability = 50 + clamp(((score - ice_score) / 500) * 10, 0, 50);
    
	    // Genera una plataforma de hielo según la probabilidad calculada
	    if (random(100) < ice_probability) {
	        type = obj_platform_ice;
	    }
	}
	for (var j = 0; j < platform_length; j++)
	{
	    var block = instance_create_layer(start_x + j * platform_width, start_y, "Platforms", type);
		array_push(platforms, block);
		
		if (platform_length > 2-(score/4000) && score > spikes_score)
		{
			var generate_spike = random(20 - (score / 450));
			// Solo genera spike sobre la plataforma creada en un 40% de casos y si es que la cantidad de spikes es menor a la cantidad de plataformas a generar - 1
			if (generate_spike <= min(1 + max((score / 500) - spikes_score, 0), 6)  && spike_count < platform_length - 1) {
			    var spike_y_position = start_y - platform_height;
        
			    // Verificar que no haya un obj_platform encima de spike_y_position
			    if (!place_meeting(start_x + j * platform_width, spike_y_position, obj_platform)) {
			        show_debug_message("Generando Spike y:" + string(spike_y_position));
			        instance_create_layer(start_x + j * platform_width, spike_y_position, "Platforms", obj_spike);
			        spike_count++;
			    }
			}
		}
	}
}