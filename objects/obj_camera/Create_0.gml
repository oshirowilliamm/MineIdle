//posição do sapo
alvo_x = noone;
alvo_y = noone;

//margem da camera
margem = 10;

//offset da camera
altura = 30;

//variaveis da camera e zoom da refinação
cam = view_camera[0];
cam_width = camera_get_view_width(cam);
cam_height = camera_get_view_height(cam);
zoom = .8;
foco = 0;


segue_player = function()
{
    if (!instance_exists(obj_player)) return;
    
    //indo pro destino do foco
    var _destino = global.refinacao_aberta ? 1 : 0;
    foco = lerp(foco, _destino, .05);
    
    //camera normal no sapo
    var _px = obj_player.x;
    var _py = obj_player.y - altura;
    
    if (alvo_x == noone)
    {
        alvo_x = _px;
        alvo_y = _py;
    }
    
    alvo_x = clamp(alvo_x, _px - margem, _px + margem);
    alvo_y = clamp(alvo_y, _py - margem, _py + margem);
    
    var _x = clamp(alvo_x - cam_width / 2, 0, room_width - cam_width);
    var _y = clamp(alvo_y - cam_height / 2, 0, room_height - cam_height);
    
    //camera na lesma
    if (instance_exists(obj_lesma))
    {
        var _w = cam_width * zoom;
        var _h = cam_height * zoom;
        var _xlesma = clamp(obj_lesma.x - 60 - _w / 2, 0, room_width - _w);
        var _ylesma = clamp(obj_lesma.y - 60 - _h / 2, 0, room_height - _h);
        
        //misturando A e B
        _x = lerp(_x, _xlesma, foco);
        _y = lerp(_y, _ylesma, foco);
    }
    
    //aplicando o tamanho e a posição
    var _zoom = lerp(1, zoom, foco);
    camera_set_view_size(cam, cam_width * _zoom, cam_height * _zoom);
    camera_set_view_pos(cam, _x + global.shake_x, _y + global.shake_y);
}

atualiza_camera = function()
{
    //camera no player
    if (array_contains(global.rooms_mina, room) || room == rm_vila)
    {
        segue_player();
    }
    //camera sem seguir ngm
    else
    {
        var _x = (room_width / cam_width) / 2;
        var _y = (room_height / cam_height) / 2;
        
        camera_set_view_size(cam, cam_width, cam_height);
        camera_set_view_pos(cam, _x + global.shake_x, _y + global.shake_y);
    }
}

atualiza_camera();