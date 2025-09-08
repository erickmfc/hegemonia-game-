/// @description Desenhar área de seleção
if (selecionando) {
    // Usar coordenadas do mundo (considerando zoom e câmera)
    var world_x = camera_get_view_x(view_camera[0]) + mouse_x / camera_get_view_width(view_camera[0]) * camera_get_view_width(view_camera[0]);
    var world_y = camera_get_view_y(view_camera[0]) + mouse_y / camera_get_view_height(view_camera[0]) * camera_get_view_height(view_camera[0]);
    
    draw_set_color(c_white);
    draw_set_alpha(0.3);
    draw_rectangle(inicio_selecao_x, inicio_selecao_y, world_x, world_y, false);
    draw_set_alpha(1);
}