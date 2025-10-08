/// @description Controle de seleção de unidades

// Selecionar unidade com clique esquerdo
if (mouse_check_button_pressed(mb_left)) {
    // Verificar se clicou em uma unidade (usando coordenadas simples primeiro)
    var unidade_clicada = instance_position(mouse_x, mouse_y, obj_infantaria);
    if (unidade_clicada != noone) {
        // Se não estiver segurando Ctrl, desselecionar todas primeiro
        if (!keyboard_check(vk_control)) {
            with (obj_infantaria) {
                selecionado = false;
            }
        }
        unidade_clicada.selecionado = true;
        show_debug_message("Unidade selecionada!");
    } else {
        // Se clicou em lugar vazio e não está segurando Ctrl, desselecionar todas
        if (!keyboard_check(vk_control)) {
            with (obj_infantaria) {
                selecionado = false;
            }
        }
    }
}

// Seleção múltipla com arrastar (opcional)
if (mouse_check_button(mb_left)) {
    if (!selecionando) {
        selecionando = true;
        // Usar coordenadas do mundo (considerando zoom e câmera)
        inicio_selecao_x = camera_get_view_x(view_camera[0]) + mouse_x / camera_get_view_width(view_camera[0]) * camera_get_view_width(view_camera[0]);
        inicio_selecao_y = camera_get_view_y(view_camera[0]) + mouse_y / camera_get_view_height(view_camera[0]) * camera_get_view_height(view_camera[0]);
    }
} else {
    if (selecionando) {
        // Finalizar seleção múltipla
        selecionando = false;
        
        // Usar coordenadas do mundo (considerando zoom e câmera)
        var world_x = camera_get_view_x(view_camera[0]) + mouse_x / camera_get_view_width(view_camera[0]) * camera_get_view_width(view_camera[0]);
        var world_y = camera_get_view_y(view_camera[0]) + mouse_y / camera_get_view_height(view_camera[0]) * camera_get_view_height(view_camera[0]);
        
        // Selecionar unidades dentro da área
        var min_x = min(inicio_selecao_x, world_x);
        var max_x = max(inicio_selecao_x, world_x);
        var min_y = min(inicio_selecao_y, world_y);
        var max_y = max(inicio_selecao_y, world_y);
        
        with (obj_infantaria) {
            if (x >= min_x && x <= max_x && y >= min_y && y <= max_y) {
                selecionado = true;
            }
        }
    }
}