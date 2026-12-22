cam = view_camera[0];

//medidas base
cam_width = camera_get_view_width(cam);
cam_height  = camera_get_view_height(cam);

//zoom
zoom_speed = .15; //speed do lerp do zoom

//arrastar
mouse_x_prev = 0;
mouse_y_prev = 0;
arrastando   = false;

//shake
shake_x = 0;
shake_y = 0;



centraliza_camera = function()
{
    if (instance_exists(obj_upgrade))
    {
        //pegando o tamanho da cam
        var _w = cam_width * global.zoom_upgrade;
        var _h = cam_height * global.zoom_upgrade;
        
        //centralizando
        var _x, _y;
        
        //upgrades normal
        if (room = rm_upgrade)
        {
            _x = inicio.x - _w / 2;
            _y = inicio.y - 30 - _h / 2;
        }
        //upgrades teste
        else
        {
            _x = 3520 - _w / 2;
            _y = 1968 - 30 - _h / 2;
        }
        
        //travando os valores
        _x = clamp(_x, 0, room_width - _w);
        _y = clamp(_y, 0, room_height - _h);
        
        //aplicando o tamanho e a posição
        camera_set_view_size(cam, _w, _h);
        camera_set_view_pos(cam, _x, _y);
    }
}

processa_zoom = function()
{
    //lendo scroll
    var _scroll = mouse_wheel_down() - mouse_wheel_up();
    
    if (_scroll != 0)
    {
        //aplicando o zoom
        global.indice_zoom += _scroll;
        global.indice_zoom = clamp(global.indice_zoom, 0, array_length(global.zoom_niveis) - 1);
    }
    
    //suavizando o zoom
    global.zoom_upgrade = lerp(global.zoom_upgrade, global.zoom_niveis[global.indice_zoom], zoom_speed);
    
    //novo tamanho do view
    var _novo_w = cam_width * global.zoom_upgrade;
    var _novo_h = cam_height  * global.zoom_upgrade;
    
    //posicao relativa do mouse na tela (0.0 a 1.0)
    var _porc_x = window_mouse_get_x() / window_get_width();
    var _porc_y = window_mouse_get_y() / window_get_height();
    
    //desloca a camera para aproximar onde o mouse aponta
    var _cam_w = camera_get_view_width(cam);
    var _cam_h = camera_get_view_height(cam);
    
    var _cam_x = camera_get_view_x(cam) + (_cam_w - _novo_w) * _porc_x;
    var _cam_y = camera_get_view_y(cam) + (_cam_h - _novo_h) * _porc_y;
    
    return 
    { 
        x: _cam_x, 
        y: _cam_y, 
        width: _novo_w, 
        height: _novo_h 
    };
}

processa_arrasto = function(_cam_x, _cam_y, _cam_w, _cam_h)
{
    var _janela_mx = window_mouse_get_x();
    var _janela_my = window_mouse_get_y();
    var _mouse = mouse_check_button(mb_right) || mouse_check_button(mb_middle);
    var _mouse_pressed = mouse_check_button_pressed(mb_right) || mouse_check_button_pressed(mb_middle);
    var _mouse_released = mouse_check_button_released(mb_right) || mouse_check_button_released(mb_middle);
    
    //inicio do clique
    if (_mouse_pressed) 
    {
        arrastando = true;
        mouse_x_prev = _janela_mx;
        mouse_y_prev = _janela_my;
    }
    
    //durante o movimento
    if (_mouse && arrastando) 
    {
        var _delta_x = _janela_mx - mouse_x_prev;
        var _delta_y = _janela_my - mouse_y_prev;
        
        //proporcao pixel tela para pixel room
        var _fator_x = _cam_w / window_get_width();
        var _fator_y = _cam_h / window_get_height();
        
        _cam_x -= _delta_x * _fator_x;
        _cam_y -= _delta_y * _fator_y;
        
        mouse_x_prev = _janela_mx;
        mouse_y_prev = _janela_my;
    }
    
    //fim do clique
    if (_mouse_released) 
    {
        arrastando = false;
    }
    
    return 
    { 
        x: _cam_x, 
        y: _cam_y 
    };
}

camera_funcionamento = function()
{
    //tirando o shake do frame anterior
    camera_set_view_pos(cam, camera_get_view_x(cam) - shake_x, camera_get_view_y(cam) - shake_y);
    
    //calcula o zoom e foco
    var _zoom = processa_zoom();
    
    //calcula o arrasto da camera
    var _pos = processa_arrasto(_zoom.x, _zoom.y, _zoom.width, _zoom.height);
    
    //travamento nos limites da room
    var _x_final = clamp(_pos.x, 0, room_width - _zoom.width);
    var _y_final = clamp(_pos.y, 0, room_height - _zoom.height);
    
    //valor do shake
    shake_x = round(global.shake_x * global.zoom_upgrade);
    shake_y = round(global.shake_y * global.zoom_upgrade);
    
    //aplicação na camera
    camera_set_view_size(cam, round(_zoom.width), round(_zoom.height));
    camera_set_view_pos(cam, round(_x_final) + shake_x, round(_y_final) + shake_y);
}