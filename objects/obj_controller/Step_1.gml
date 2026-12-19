global.cursor = 0;

//variaveis de mouse
global.mouse_hold       = mouse_check_button(mb_left);
global.mouse_pressed    = mouse_check_button_pressed(mb_left);
global.mouse_released   = mouse_check_button_released(mb_left);

//fazendo o click segurado
click_segurado();

//pausando o jogo
pausando();