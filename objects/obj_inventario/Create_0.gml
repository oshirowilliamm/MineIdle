escala = global.escala_hud;

x_geral = 0;
y_geral = display_get_gui_height() / 2 - 200;

//variaveis do livro
x_livro = 0;
y_livro = (display_get_gui_height() / 2) + 60;
x_minerio = 0;
y_minerio = 0;

//variaveis do texto
texto_xscale = .15;
texto_yscale = .15;
espaco_x = 130;
espaco_y = 130;
espaco_y_linha = 65;

//variaveis de controle
inventario = false;
desenhar = false;

//controle para criar a pagina somente uma vez
pagina_criada = false;
colunas_atual = 0;
cristal_atual = false;

//pagina que muda o bioma
pagina_atual = 0;

info = noone;





abre_inventario = function()
{
    //se tiver nas lojas
    if (array_contains(global.rooms_loja, room) || global.refinacao_aberta)
    {
        x_geral = lerp(x_geral, 450, .1);
        inventario = true;
        desenhar = true;
        return;
    }
    
    //se tiver na vila
    if (inventario)
    {
        //puxando o livro
        x_geral = lerp(x_geral, 450, .1);
    }
    else
    {
        //devolvendo o livro
        x_geral = lerp(x_geral, 0, .1);
        
        //esconde os itens
        if (x_geral <= 0.5) 
        {
            desenhar = false;
            
            //se a pagina estava criada, nos a destruimos e destrancamos
            if (pagina_criada)
            {
                instance_destroy(obj_minerio_inv);
                pagina_criada = false;
            }
        }
    }
}

atualiza_livro = function()
{
    x_livro = x_geral - (sprite_get_width(spr_livro) * escala) + 80;
    x_minerio = x_livro + 105;
    y_minerio = y_livro - 240;
}

checa_colunas = function()
{
    var _col = 1;
    
    //se descobrir refinado, aumenta pra dois
    if (struct_names_count(global.inventario_global.refinados) > 0)
    {
        _col = 2;
    }
    
    //se descobrir especial, aumenta pra tres
    if (struct_names_count(global.inventario_global.especiais) > 0)
    {
        _col = 3;
    }
    
    return _col;
}

checa_cristais = function()
{
    //rodando os itens da pagina atual para separar o cristal
    for (var i = 0; i < array_length(global.paginas_livro[pagina_atual]); i++) 
    {
    	var _item = global.paginas_livro[pagina_atual][i];
        
        if (global.minerios[$ _item].tipo == "cristal")
        {
            //se o cristal ja tiver sido pego, retorna true
            return global.inventario_global.minerios[$ _item] != undefined;
        }
    }
    
    return false;
}

colunas_novas = function()
{
    //se a coluna aumentou, reseta as colunas
    if (pagina_criada && (checa_colunas() != colunas_atual || checa_cristais() != cristal_atual))
    {
        instance_destroy(obj_minerio_inv);
        pagina_criada = false;
        
        return true;
    }
    
    return false;
}

cria_pagina = function()
{
    if (!desenhar) return;
    if (colunas_novas()) return;
    if (pagina_criada) return;
    
    //pagina em que estamos
    var _pagina = global.paginas_livro[pagina_atual];
    
    //checando os refinados e os cristais para não aparecerem no começo
    colunas_atual = checa_colunas();
    cristal_atual = checa_cristais();
    
    //pegando a posição da pedra e do cristal
    var _xpedra;
    
    if (cristal_atual && room == rm_vila)
    {
        _xpedra = x_minerio + espaco_x - espaco_x / 2;
    }
    else
    {
        _xpedra = x_minerio + espaco_x;
    }
    
    //desenhando todos os minerios
    for (var i = 0; i < array_length(_pagina); i++)
    {
        var _item   = _pagina[i];
        
        //criando a pedra
        if (global.minerios[$ _item].tipo == "pedra")
        {
            var _infos = {item: _item, categoria: "minerios", sprite: spr_minerios};
            instance_create_depth(_xpedra, y_minerio, -9999, obj_minerio_inv, _infos);
        }
        //criando o cristal
        else if (global.minerios[$ _item].tipo == "cristal")
        {
            if (checa_cristais() && room == rm_vila)
            {
                var _infos = {item: _item, categoria: "minerios", sprite: spr_minerios};
                instance_create_depth(_xpedra + espaco_x, y_minerio, -9999, obj_minerio_inv, _infos);
            }
        }
        //resto dos minerios
        else
        {
            var _xpos = x_minerio + espaco_x - (colunas_atual - 1) * espaco_x / 2;
            var _yatual = y_minerio + (i * espaco_y);
            
            //////// BRUTOS /////////
            var _infos = {item: _item, categoria: "minerios", sprite: spr_minerios};
            instance_create_depth(_xpos, _yatual, -9999, obj_minerio_inv, _infos);
            
            //////// REFINADOS /////////
            if (colunas_atual >= 2)
            {
                var _item_refinado = _item + "_refinado";
                
                _infos = {item: _item_refinado, categoria: "refinados", sprite: spr_refinados};
                instance_create_depth(_xpos + espaco_x, _yatual, -9999, obj_minerio_inv, _infos);
            }
            
            //////// ESPECIAIS /////////   
            if (colunas_atual >= 3)
            {
                var _item_especial = _item + "_especial";
                
                _infos = {item: _item_especial, categoria: "especiais", sprite: spr_refinados};
                instance_create_depth(_xpos + espaco_x * 2, _yatual, -9999, obj_minerio_inv, _infos);
            }
        }
    }
    
    pagina_criada = true;
}

desenha_linhas = function()
{
    if (!desenhar) return;
    
    var _total_linhas = array_length(global.paginas_livro[pagina_atual]);
    
    var _x1 = x_minerio - 57;
    var _x2 = x_minerio + 315;
    var _yinicial = y_minerio;
    
    for (var i = 0; i < _total_linhas - 1; i++)
    {
        var _y =  _yinicial + (i * espaco_y) + espaco_y_linha;
        draw_line_width_colour(_x1, _y, _x2, _y, 4, #DEC6A4, #DEC6A4);
    }
}

desenha_inventario = function()
{
    //sprite do livro
    draw_sprite_ext(spr_livro, 0, x_livro, y_livro, escala, escala, 0, c_white, 1);
    
    //linhas de divisória
    desenha_linhas();
    
    //selo
    //draw_sprite_ext(spr_selo, 0, x_geral - 221, y_livro + 225, escala, escala, 0, c_white, 1);
    
    //interagindo
    if (mouse_sobre_ui(x_livro, y_livro, spr_livro, escala))
    {
        //som
        if (!inventario && (!array_contains(global.rooms_loja, room) && !global.refinacao_aberta))
        {
            toca_som(snd_livro_abre);
        }
        
        //abrindo o livro
        inventario = true;
        desenhar = true;
    }
    else
    {
        //som
        if (inventario && (!array_contains(global.rooms_loja, room) && !global.refinacao_aberta))
        {
            toca_som(snd_livro_fecha);
        }
        
        inventario = false;
    }
}


atualiza_livro();
