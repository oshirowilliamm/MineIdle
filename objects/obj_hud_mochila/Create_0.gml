escala = new efeito_escala();

//posição
x_mochila = 160;
y_mochila = 0;

//texto da mochila
texto_desenhado = 0;
peso_atual = 0;

//variaveis do texto de aviso
tempo_aviso = 4 * FPS;
timer_aviso = 0;

//variaveis do texto voador
texto_voador = noone;
peso_voador  = 0;

//estado da mochila pra quando ta aberto ou fechado
estado = noone;
frame = 0;





player_desmaio = function()
{
    if (!instance_exists(obj_player)) return;
    
    //se o player estiver desmaiando, tira a hud
    if (obj_player.estado == obj_player.estado_desmaio)
    {
        return true;
    }
    
    return false;
}

porcentagem = function(_peso = peso_atual)
{
    return (_peso / upgrade_valor("mochila")) * 100;
}

avisa_cheia = function()
{
    //se a mochila n tiver cheia, n tem aviso
    if (porcentagem() < 100) return;
    
    //rodando timer do texto
    if (timer_aviso > 0)
    {
        timer_aviso--;
        return;
    }
    
    //criando o aviso
    var _struct = {texto: "Minha mochila está cheia"};
    instance_create_depth(obj_player.x, obj_player.yy - 20, -9999, obj_efx_mensagem, _struct);
    
    //resetando o timer
    timer_aviso = tempo_aviso;
}

texto_capacidade = function()
{
    scribble_anim_wave(2, .1, .1);
    
    var _x = x_mochila + 5;
    var _y = y_mochila - 40;
    var _xscale = 3 * escala.xscale;
    var _yscale = 3 * escala.yscale;
    
    //se n ta cheio
    if (porcentagem() < 100)
    {
        var _texto = string("[wave]{0}kg[/]", round(texto_desenhado));
        texto_scribble(_x, _y, _texto, _xscale, _yscale, 1);
    }
    //se ta cheio
    else
    {
        var _texto = "[shake][wheel]CHEIO[/]";
        texto_scribble(_x, _y, _texto, _xscale, _yscale, 1,, cor_negativo);
    }
}

infos = function()
{
    var _escala_x = global.escala_hud * escala.xscale;
    var _escala_y = global.escala_hud * escala.yscale;
    
    var _mouse_sobre = mouse_sobre_ui(x_mochila, y_mochila, spr_mochila_abrindo, _escala_x, _escala_y);
    
    //se o mouse tiver em cima, cria a info
    if (_mouse_sobre)
    {
        var _x = x_mochila;
        var _y = y_mochila - 130;
        var _texto = string("{0} / {1}kg", round(texto_desenhado), upgrade_valor("mochila"));
        
        texto_scribble(_x, _y, _texto,,, 1, 1);
    }
}

mochila_aberta = function()
{
    //so desenha na mina
    if (!array_contains(global.rooms_mina, room)) return;
    
    var _x = x_mochila;
    var _y = y_mochila;
    var _escala_x = global.escala_hud * escala.xscale;
    var _escala_y = global.escala_hud * escala.yscale;
    var _porc = porcentagem(peso_atual);
    
    //fundo
    draw_sprite_ext(spr_mochila_aberta, 1, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
    //cheia, treme
    if (_porc >= 100)
    {
        _x += random_range(-2, 2);
        _y += random_range(-2, 2);
    }
    
    //itens caindo
    with (obj_item_mochila) 
    {
    	draw_sprite_ext(sprite_index, image_index, x, y, global.escala_hud, global.escala_hud, image_angle, image_blend, image_alpha);
    }
    
    //minerios dentro da mochila
    if (_porc > 0)
    {
        var _index = 2 + min(floor(_porc / 20), 5);
        draw_sprite_ext(spr_mochila_aberta, _index, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    }
    
    //frente
    draw_sprite_ext(spr_mochila_aberta, 0, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
    texto_capacidade();
    infos();
}

estado_fechado = function()
{
    draw_sprite_ext(spr_mochila_fechada, 0, x_mochila, y_mochila, global.escala_hud, global.escala_hud, 0, c_white, 1);
    
    //quando tiver algum item na mochila, a mochila abre
    if (global.mochila.peso_atual > 0)
    {
        frame = 0;
        estado = estado_abrindo;
    }
}

estado_abrindo = function()
{
    //mochila com animação
    var _frame = (10 * frame) / FPS;
    var _frame_desenhado = min(_frame, sprite_get_number(spr_mochila_abrindo) - 1);
    draw_sprite_ext(spr_mochila_abrindo, _frame_desenhado, x_mochila, y_mochila, global.escala_hud, global.escala_hud, 0, c_white, 1);
    
    //itens caindo
    with (obj_item_mochila) 
    {
    	draw_sprite_ext(sprite_index, image_index, x, y, global.escala_hud, global.escala_hud, image_angle, image_blend, image_alpha);
    }
    
    //quando terminar de abrir, fica so aberta
    if (_frame >= sprite_get_number(spr_mochila_abrindo))
    {
        estado = mochila_aberta;
    }
}


estado = estado_fechado;