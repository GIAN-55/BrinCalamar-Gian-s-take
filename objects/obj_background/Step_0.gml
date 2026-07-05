/// @description Insert description here
// You can write your code in this editor

/// @description Insert description here
// Puedes escribir tu código en este editor

// Mover ambas posiciones hacia abajo en función de la velocidad del jugador
y1 += speed;
y2 += speed;
y3 = -speed
x = 0;

// Si el fondo original sale del room, reiniciarlo justo encima del otro fondo
if (y1 >= room_height + obj_player.camera_y) {
    y1 = y2 - sprite_height;
}

// Si el fondo copia sale del room, reiniciarlo justo encima del fondo original
if (y2 >= room_height + obj_player.camera_y) {
    y2 = y1 - sprite_height;
}
