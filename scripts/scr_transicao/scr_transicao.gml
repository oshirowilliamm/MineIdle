global.transicao = false;

#macro EM_TRANSICAO if (global.transicao) exit
#macro EM_DESCOBRINDO if (instance_exists(obj_transicao) && obj_transicao.estado == obj_transicao.estado_descobrindo) exit



//função que chama a transicao
function cria_transicao(_destino = noone, _xplayer = -1, _yplayer = -1)
{
    //se tiver rolando uma transicao, n ativa
    if (global.transicao) return;
    
    //se o destino n existe, rola um debug
    if (!room_exists(_destino)) 
    {
        show_message("defina um destino")
        return;
    }
    
    //avisando que a transicao esta true
    global.transicao = true;
    
    //criando o objeto transição
    instance_create_depth(0, 0, 0, obj_transicao, {destino: _destino});
    
    //se o destino for a vila é diferente
    if (_destino == rm_vila)
    {
        //sem destino guardado, nasce no spawn padrao da vila
        if (global.dest_x == -1)
        {
            global.spawn_x = SPAWN_X_VILA;
            global.spawn_y = SPAWN_Y_VILA;
        }
        //spawn de cada loja
        else
        {
            global.spawn_x = global.dest_x;
            global.spawn_y = global.dest_y;
            
            global.dest_x = -1;
            global.dest_y = -1;
        }
    }
    //definindo spawn de outros destinos
    else
    {
        global.spawn_x = _xplayer;
        global.spawn_y = _yplayer;
    }
}   