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
    var _tela_run = instance_exists(obj_corda) && obj_corda.tela;
    
    //so roda o tempo se n esta com a tela da jornada ou pausada
    if (!_tela_run && !pause) global.tempo_run++;
}
else
{
    global.tempo_run = 0;
}
