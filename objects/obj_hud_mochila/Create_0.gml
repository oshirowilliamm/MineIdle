escala = new efeito_escala();

//posição
x_mochila = 160;
y_mochila = 0;

//texto da mochila
texto_desenhado = 0;
peso_atual = 0;

//texto de aviso do player
texto_aviso = false;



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
    if (porcentagem() < 100)
    {
        texto_aviso = false;
        return;
    }
    
    //se o texto n foi criado, cria
    if (texto_aviso || !instance_exists(obj_player)) return;
    
    //avisando o aviso foi criado
    texto_aviso = true;
    
    //criando o aviso
    var _struct = {texto: "Minha mochila está cheia", timer_alpha: 200};
    instance_create_depth(obj_player.x, obj_player.yy - 20, -9999, obj_texto_player, _struct);
}

texto_capacidade = function(_xmochila, _ymochila)
{
    scribble_anim_wave(3, .1, .1);
    
    //texto da porcentagem
    var _texto = "[wave]" + string(round(porcentagem(texto_desenhado))) + "%[/]";
    var _cor = c_white;
    
    //se ficar cheio, mostra o cheio
    if (porcentagem() >= 100)
    {
        _texto = "[shake][wheel]CHEIO[/]";
        _cor = cor_negativo;
    }
    
    //texto
    texto_scribble(x_mochila + 5, y_mochila - 10, _texto, 3 * escala.xscale, 3 * escala.yscale, 1, , _cor);
}

desenha_mochila = function()
{
    //so desenha na mina
    if (!array_contains(global.rooms_mina, room)) return;
    
    var _x = x_mochila;
    var _y = y_mochila;
    var _escala_x = global.escala_hud * escala.xscale;
    var _escala_y = global.escala_hud * escala.yscale;
    var _porc = porcentagem(peso_atual);
    
    //fundo
    draw_sprite_ext(spr_mochila, 1, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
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
        draw_sprite_ext(spr_mochila, _index, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    }
    
    //frente
    draw_sprite_ext(spr_mochila, 0, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
    texto_capacidade();
}
