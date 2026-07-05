// Obtener el jugador (obj_player)
var follow_player = obj_player;

// Definir el límite superior e inferior para la cámara
var limit_top = 0;  // Asegurar que la cámara no suba más allá de esta posición
var limit_bottom = room_height;  // Ajuste inferior (debería ser el límite visible del room)
var half_room = room_height * 0.6; // Mitad del room

if (follow_player.y > limit_top + 100 && follow_player.y < limit_bottom - 100) {
    if (!place_meeting(follow_player.x, follow_player.y + 1, obj_platform) && follow_player.vertical_speed != 0) {
        
		// Cuando el jugador está subiendo y está por encima de la mitad de la sala
        if (follow_player.y < half_room && follow_player.vertical_speed < 0) {
            with (obj_platform) {
                y -= follow_player.vertical_speed;
            }
			with (obj_spike) {
				y -= follow_player.vertical_speed;
			}
			with (obj_platform_ice) {
                y -= follow_player.vertical_speed;
            }
			obj_background.y1 -= follow_player.vertical_speed;
			obj_background.y2 -= follow_player.vertical_speed;
			obj_background.y3 -= follow_player.vertical_speed;
            if (follow_player.vertical_speed < 0) {
                score += 5;
            } else if (follow_player.vertical_speed > 0) {
                score -= 5;
            }
        }

        // Cuando el jugador está bajando y está por debajo de la mitad de la sala
        if (follow_player.y > half_room && follow_player.vertical_speed > 0) {
            with (obj_platform) {
                y -= follow_player.vertical_speed; // Ajusta la velocidad de desplazamiento de las plataformas
            }
			with (obj_spike) {
				y -= follow_player.vertical_speed;
			}
			with (obj_platform_ice) {
                y -= follow_player.vertical_speed;
            }
			obj_background.y1 -= follow_player.vertical_speed*0.5;
			obj_background.y2 -= follow_player.vertical_speed*0.5;
			obj_background.y3 -= follow_player.vertical_speed*0.5;
            if (follow_player.vertical_speed > 0) {
                score -= 5;
            }
        }
    }
}
