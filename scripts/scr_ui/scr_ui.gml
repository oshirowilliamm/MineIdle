//detecta o mouse sobre alguma coisa no draw gui
function mouse_sobre_ui(_x, _y, _sprite, _escala_x = 1, _escala_y = _escala_x)
{
    //mouse
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);    
    
    //tamanho da sprite
    var _w  = sprite_get_width(_sprite) * _escala_x;
    var _h  = sprite_get_height(_sprite) * _escala_y;
    var _ox = sprite_get_xoffset(_sprite) * _escala_x;
    var _oy = sprite_get_yoffset(_sprite) * _escala_y;
    
    //posição
    var _x1 = _x - _ox;
    var _y1 = _y - _oy;
    var _x2 = _x1 + _w;
    var _y2 = _y1 + _h;
    
    //retangulo
    return point_in_rectangle(_mx, _my, _x1, _y1, _x2, _y2);
}

//converte uma posição da room em uma posição da gui
function room_to_gui(_x, _y, _cam = view_camera[0])
{
    var _cam_x = camera_get_view_x(_cam);
    var _cam_y = camera_get_view_y(_cam);
    var _cam_w = camera_get_view_width(_cam);
    var _cam_h = camera_get_view_height(_cam);
    
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    
    //convertendo
    var _xgui = ((_x - _cam_x) / _cam_w) * _gui_w;
    var _ygui = ((_y - _cam_y) / _cam_h) * _gui_h;
    
    return
    {
        x: _xgui,
        y: _ygui
    }
}

//converte uma posição da gui em uma posição da room
function gui_to_room(_x, _y, _cam = view_camera[0])
{
    var _cam_x = camera_get_view_x(_cam);
    var _cam_y = camera_get_view_y(_cam);
    var _cam_w = camera_get_view_width(_cam);
    var _cam_h = camera_get_view_height(_cam);
    
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    
    //convertendo
    var _xroom = _cam_x + (_x / _gui_w) * _cam_w;
    var _yroom = _cam_y + (_y / _gui_h) * _cam_h;
    
    return
    {
        x: _xroom,
        y: _yroom
    }
}