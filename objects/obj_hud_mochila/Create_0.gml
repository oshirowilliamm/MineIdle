escala = new efeito_escala();
itens_caindo = [];
peso_desenhado = 0;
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


recolhe_itens = function()
{
    //se a lista tiver vazio, n faz nada
    if (array_length(itens_caindo) == 0) return;
    
    //força os itens a serem coletados
    for (var i = 0; i < array_length(itens_caindo); i++)
    {
        var _item = itens_caindo[i];
        
        //criando a chave se n tem
        if (global.mochila.itens[$ _item.tipo] == undefined)
        {
            global.mochila.itens[$ _item.tipo] = 0;
        }
        
        //adicionando o minerio e o peso
        global.mochila.itens[$ _item.tipo]++;
        global.mochila.peso_atual += _item.peso;
    }
    
    //esvaziando a lista
    itens_caindo = [];
}    

drops_caindo = function(_xmochila, _ymochila)
{
    //rodando a lista de tras pra frente pra poder deletar mais facil
    for (var i = array_length(itens_caindo) - 1; i >= 0; i--)
    {
        var _item = itens_caindo[i];
        
        //aplicando velocidade
        _item.vspd += .5;
        _item.y += _item.vspd;
        
        //desenhando a sprite
        draw_sprite_ext(spr_minerios_sacola, _item.frame, _xmochila, _item.y, global.escala_hud, global.escala_hud, 0, c_white, 1);
        
        //apagando se chegou na mochila
        if (_item.y >= _ymochila)
        {
            //criando a chave
            if (global.mochila.itens[$ _item.tipo] == undefined)
            {
                global.mochila.itens[$ _item.tipo] = 0;
            }
            
            //adicionando minerio
            global.mochila.itens[$ _item.tipo]++;
            
            //adicionando peso
            global.mochila.peso_atual += _item.peso;
            
            //efeito
            escala.squash(1.5, .5);
            
            //efeito de texto voador
            var _txt = instance_create_depth(0, 0, -9999, obj_texto_voador, {xx: _xmochila, yy: _ymochila});
            _txt.texto = "[wave]+" + string(_item.peso) + "kg[/]";
            
            //deletando o item da array
            array_delete(itens_caindo, i, 1);
        }
    }
}

texto_capacidade = function(_xmochila, _ymochila)
{
    scribble_anim_wave(3, .1, .1)
    
    //posição do texto
    var _xscale = 2 * escala.xscale;
    var _yscale = 2 * escala.yscale;
    var _x = _xmochila + 5;
    var _y = _ymochila - 10;
    var _cor = c_white;
    
    //porcentagem
    peso_desenhado = lerp(peso_desenhado, global.mochila.peso_atual, .1);
    var _porc = round((peso_desenhado / upgrade_valor("mochila")) * 100);
    var _texto = "";
    
    if (_porc < 100)
    {
        texto_aviso = false;
        
        _texto = "[wave]" + string(_porc) + "%[/]";
        _cor = c_white;
    }
    else
    {
        _texto = "[shake][wheel]FULL[/]";
        _cor = cor_negativo;
        
        //texto no player
        var _xtxt = obj_player.x;
        var _ytxt = obj_player.yy - 20;
        var _struct = {texto: "Minha mochila está cheia", timer_alpha: 200};
        
        if (!texto_aviso)
        {
            texto_aviso = true;
            instance_create_depth(_xtxt, _ytxt, -9999, obj_texto_player, _struct);
        }
    }  
    
    //texto
    texto_scribble(_x, _y, _texto, _xscale, _yscale, 1, , _cor);
}

infos = function(_xmochila, _ymochila)
{
    //só desenha se tiver algum item na mochila
    if (global.mochila.peso_atual <= 0) return;
    
    var _mouse_sobre = mouse_sobre_ui(_xmochila, _ymochila, spr_mochila, global.escala_hud);
    
    if (_mouse_sobre)
    {
        //desenhando fundo
        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);   
        var _wfundo = 400;
        var _hfundo = 350;
        var _xfundo = _xmochila + 80;
        var _min = display_get_gui_height() - _hfundo;
        var _max = _my - _hfundo / 1.5;
        var _yfundo = min(_min, _max);
        
        draw_sprite_stretched(spr_caixa_gui, 0, _xfundo, _yfundo, _wfundo, _hfundo);
        
        //desenhando a barra
        var _xbar = _xfundo + 20;
        var _ybar = _yfundo + 20;
        var _wbar = sprite_get_width(spr_barra) + 40;
        var _hbar = sprite_get_height(spr_barra) + 8;
        
        var _porc = clamp(peso_desenhado / upgrade_valor("mochila"), 0, 1);
        
        draw_sprite_stretched(spr_barra, 0, _xbar, _ybar, _wbar, _hbar);
        draw_sprite_stretched(spr_barra, 1, _xbar, _ybar, _wbar * _porc, _hbar);
        
        //desenhando o texto da capacidade
        var _xcap = _xfundo + _wfundo / 2;
        var _ycap = _ybar;
        
        if (_porc < .99)
        {
            var _texto = string("{0}kg / {1}kg", round(peso_desenhado), upgrade_valor("mochila"))
            texto_scribble(_xcap, _ycap, _texto,,, 1);
        }
        else
        {
            texto_scribble(_xcap, _ycap, "[shake][wheel]CHEIO[/]",, , 1, , cor_negativo);
        }
        
        //variaveis pro desenho dos minerios
        var _colunas = 4;
        var _espaco_x = 100;
        var _espaco_y = 70;
        var _x_inicial = _xfundo + 40;
        var _y_inicial = _ybar + 90;
        
        draw_line_width_color(_xfundo + 20, _y_inicial - 30, _xfundo + _wfundo - 20, _y_inicial - 30, 4, #1C1C33, #1C1C33);
        
        //rodando meus itens
        var _chaves = struct_get_names(global.mochila.itens);
        for (var i = 0; i < array_length(_chaves); i++)
        {
            var _item   = _chaves[i];
            var _qtd    = global.mochila.itens[$ _item];
            var _dados  = global.minerios[$ _item];
            
            //pegando a posição em grid
            var _coluna = i % _colunas;
            var _linha  = floor(i / _colunas);
            var _x = _x_inicial + (_coluna * _espaco_x);
            var _y = _y_inicial + (_linha * _espaco_y);
            
            //sprite
            draw_sprite_ext(spr_minerios_sacola, _dados.sprite, _x, _y, global.escala_hud, global.escala_hud, 0, c_white, 1);
            
            //quantidade
            texto_scribble(_x + 20, _y, "x" + string(_qtd), 1);
        }
    }
}

desenha_mochila = function()
{
    //so desenha na mina
    if (!array_contains(global.rooms_mina, room)) return;
    
    //efeito de se mexer
    var _mexe_y = sin(current_time / 300) * 3;
    var _x = 100;
    var _y = display_get_gui_height() - 100 + _mexe_y;
    
    //escalas
    var _escala_x = (global.escala_hud * escala.xscale);
    var _escala_y = (global.escala_hud * escala.yscale);
    escala.retorna(); // Processa a suavização para voltar a 1
    
    //fundo da mochila
    draw_sprite_ext(spr_mochila, 1, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
    //adicionando os minerios na mochila de acordo com o peso
    var _porc = (global.mochila.peso_atual / upgrade_valor("mochila")) * 100;
    var _index = 0;
    
    //se tiver em 100%, a mochila treme
    if (_porc >= 100)
    {
        _x += random_range(-2, 2);
        _y += random_range(-2, 2);
    }
    
    //configurando porcentagem
    if (_porc > 0 && _porc < 20)         _index = 2;
    else if (_porc >= 20 && _porc < 40)  _index = 3;
    else if (_porc >= 40 && _porc < 60)  _index = 4;
    else if (_porc >= 60 && _porc < 80)  _index = 5;
    else if (_porc >= 80 && _porc < 100) _index = 6;
    else if (_porc >= 100)               _index = 7;
    
    drops_caindo(_x, _y);
    
    //minerios da mochila
    draw_sprite_ext(spr_mochila, _index, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
    //frente da mochila
    draw_sprite_ext(spr_mochila, 0, _x, _y, _escala_x, _escala_y, 0, c_white, 1);
    
    //outras funções
    texto_capacidade(_x, _y);
    infos(_x, _y);
}
