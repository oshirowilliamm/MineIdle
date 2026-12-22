//mina
global.blocos_struct = [];

//escala da hud
global.escala_hud = 4;

//posição de spawn do player em troca de room
global.spawn_x = -1;
global.spawn_y = -1;
global.dest_x  = -1;
global.dest_y  = -1;

//rooms
global.rooms_mina = [rm_mina];
global.rooms_loja = [rm_shop, rm_shop_picareta, rm_upgrade];

//variavel pra saber qual a pedra do bioma atual (refinacao)
global.pedra_atual = "b1_pedra";

//variavel do botão de multiplicação do shop
global.modos = [1, 5, "MAX"];
global.modo_atual = 0;
global.modo_venda = global.modos[global.modo_atual];

//tela da jornada aberta
global.jornada_aberta = false;

//zoom dos upgrades
global.zoom_niveis = [.2, .5, 1, 2, 3];
global.indice_zoom = 2;
global.zoom_upgrade = global.zoom_niveis[global.indice_zoom];