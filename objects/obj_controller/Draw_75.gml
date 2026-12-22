//tela de jornada
with (obj_corda) desenha_tela();

//transicao
with (obj_transicao) desenha_transicao();

//desenhando cursor
var _onda = (sin(5 * current_time / 1000)) * .2;
var _scale = global.cursor == 1 ? 2 + _onda : 2;
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
draw_sprite_ext(spr_cursor, global.cursor, _mx, _my, _scale, _scale, 0, c_white, 1);