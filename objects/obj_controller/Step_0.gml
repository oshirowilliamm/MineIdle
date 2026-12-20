//tela cheia com f11
if (keyboard_check_pressed(vk_f11)) window_set_fullscreen(!window_get_fullscreen());

//fechar o jogo rapido com f10
if (DEBUG_MODE)
{
    if (keyboard_check_pressed(vk_f10)) game_end();
}

//pegando tempo da jornada
if (array_contains(global.rooms_mina, room))
{
    //so roda o tempo se n esta com a tela da jornada ou pausada
    if (!global.jornada_aberta && !pause) global.tempo_run++;
    
    //pegando a coluna atual
    if (instance_exists(obj_player))
    {
        var _col = floor((obj_player.x - X_INICIAL + BLOCO_WIDTH / 2) / BLOCO_WIDTH) + 1;
        
        global.coluna_run = max(global.coluna_run, _col);
    }
}
else
{
    global.tempo_run = 0;
    global.coluna_run = 0;
}
