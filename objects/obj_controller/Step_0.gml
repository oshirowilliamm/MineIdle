//tela cheia com f11
if (keyboard_check_pressed(vk_f11)) window_set_fullscreen(!window_get_fullscreen());

//fechar o jogo rapido com f10
if (DEBUG_MODE)
{
    if (keyboard_check_pressed(vk_f10)) game_end();
}