/// @description Insert description here
// You can write your code in this editor

x = 0; // Posición horizontal fija
y1 = 0;
y2 = -sprite_height; // Segunda copia del fondo para el bucle
y3 = 0
speed = 0.1; // Velocidad de movimiento vertical

if !audio_is_playing(menu_music) 
{
	audio_play_sound(menu_music, 0, 1, 0.75, undefined, 1.0);
}

