escala = new efeito_escala();
dinheiro_desenhada = global.dados.moeda;
dinheiro_anterior = global.dados.moeda;
dinheiro_cor = c_white;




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


efeitos = function()
{
    var _valor_real = global.dados.moeda;
    var _valor_anterior = dinheiro_anterior;
    
    //checando se ganhou ou perder moeda
    if (_valor_real != _valor_anterior)
    {
        //se ganhou
        if (_valor_real > _valor_anterior)
        {
            dinheiro_cor = cor_positivo;
            escala.squash(1.5, 1.5);
        }
        //se perdeu
        else
        {
            dinheiro_cor = cor_negativo;
            escala.squash(.8, .8);
        }
        
        //atualizando o valor anterior
        dinheiro_anterior = _valor_real;       
    }
    
    //retornando os efeitos
    escala.retorna();
    dinheiro_cor = merge_colour(dinheiro_cor, c_white, .07);
}

desenha_moeda = function()
{
    if (array_contains(global.rooms_mina, room)) return;
    
    //efeitos
    efeitos();
    
    //posição do fundo
    var _margem = 10;
    var _w = 250;
    var _h = 120;
    var _x = _margem;
    var _y = _margem;
    
    //posição da moeda
    var _xitem = _x + 30;
    var _yitem = _y + _h / 2 - 7;
    var _xscale = 2 * escala.xscale;
    var _yscale = 2 * escala.yscale;
    
    //desenhando fundo
    draw_sprite_stretched(spr_caixa_gui, 0, _x, _y, _w, _h);
    
    //desenhando dinheiro
    //efeito suave
    dinheiro_desenhada = lerp(dinheiro_desenhada, global.dados.moeda, .1);
    
    //sprite de moeda
    var _sprite = "[scale, 2][spr_moeda, 0][scale, 1]";
    
    //texto com formatação de moeda
    var _texto = string("{1} ${0}", formata_numero(dinheiro_desenhada), _sprite)
    
    texto_scribble(_xitem, _yitem, _texto, _xscale, _yscale,, 1, dinheiro_cor);
}