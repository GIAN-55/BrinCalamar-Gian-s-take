/// @description Insert description here
// You can write your code in this editor

// Dibujar el botón
if (is_hovered) {
    draw_set_color(color_hover); // Cambiar color si está en hover
} else {
    draw_set_color(color_normal); // Color normal
}
draw_self();

// Dibujar el texto centrado en el botón
draw_set_font(font_name);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x + sprite_width / 2, y + sprite_height / 2, button_text);

