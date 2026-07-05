/// @description Handle menu navigation with mouse and keyboard

// Detectar navegación con flechas del teclado
if (keyboard_check_pressed(vk_up)) {
    keyboard_navigation_active = true;
    selected_index = max(selected_index - 1, 0); // No permite bajar del índice 0
}
if (keyboard_check_pressed(vk_down)) {
    keyboard_navigation_active = true;
    selected_index = min(selected_index + 1, array_length(menu_buttons) - 1); // No permite superar el último índice
}

// Detectar navegación con mouse
var mouse_hover_index = -1;
for (var i = 0; i < array_length(menu_buttons); i++) {
    if (mouse_x > menu_buttons[i].x && mouse_x < menu_buttons[i].x + menu_buttons[i].sprite_width &&
        mouse_y > menu_buttons[i].y && mouse_y < menu_buttons[i].y + menu_buttons[i].sprite_height) {
        mouse_hover_index = i; // Identificar el índice del botón bajo el mouse
        break;
    }
}

// Si el mouse está sobre un botón, activar navegación por mouse y borrar selección de teclado
if (mouse_hover_index != -1) {
    keyboard_navigation_active = false;
    selected_index = -1; // Borrar selección hecha con teclado
}

// Actualizar el estado de hover para los botones
for (var i = 0; i < array_length(menu_buttons); i++) {
    if (keyboard_navigation_active) {
        // Con teclado, solo el botón seleccionado se resalta
        menu_buttons[i].is_hovered = (i == selected_index);
    } else {
        // Con mouse, el botón bajo el mouse se resalta
        menu_buttons[i].is_hovered = (i == mouse_hover_index);
    }
}

// Detectar selección con Enter o clic
if (keyboard_check_pressed(vk_enter)) {
    var action_index = keyboard_navigation_active ? selected_index : mouse_hover_index;
    if (action_index != -1) {
        with (menu_buttons[action_index]) {
            button_action();
        }
    }
}
