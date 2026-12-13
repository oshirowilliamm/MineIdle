//deixando jogo aleatorio
randomise();


//toca audio
function toca_som(_snd, _pitch = .1)
{
    var _p = random_range(1 - _pitch, 1 + _pitch);
    audio_play_sound(_snd, 0, 0, , , _p);
}

//cria os objetos persistentes no começo da room
function cria_persistentes(_player = true, _controller = true, _hud = true, _debug = true)
{
    //player
    if (!instance_exists(obj_player) && _player) 
    {
        //definindo posição do player na mina
        if (array_contains(global.rooms_mina, room))
        {
            global.spawn_x = SPAWN_X_MINA;
            global.spawn_y = SPAWN_Y_MINA;
        }
        //na vila
        else
        {
            global.spawn_x = SPAWN_X_VILA;
            global.spawn_y = SPAWN_Y_VILA;
        }
        
        //criando a layer
        if (!layer_exists("Player"))
        {
            layer_create(0, "Player");
        }
        
        instance_create_layer(global.spawn_x, global.spawn_y, "Player", obj_player);
    }
    
    //controller
    if (!instance_exists(obj_controller) && _controller) 
    {
        instance_create_layer(0, 0, "HUD", obj_controller);
    }
    
    //hud
    if (!instance_exists(obj_hud) && _hud) 
    {
        instance_create_layer(0, 0, "HUD", obj_hud);
    }
    
    //debug
    if (DEBUG_MODE && !instance_exists(obj_debug) && _debug) 
    {
        instance_create_layer(0, 0, "HUD", obj_debug);
    }
}


//mensagem de debug: vai pro console e aparece na tela (obj_debug)
//uso: log_debug("bloco quebrado: " + tipo_bloco);
function log_debug(_texto)
{
    if (!DEBUG_MODE) return;
    
    _texto = string(_texto);
    show_debug_message("[debug] " + _texto);
    
    if (instance_exists(obj_debug)) obj_debug.adiciona_log(_texto);
}
