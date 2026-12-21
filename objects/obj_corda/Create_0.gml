event_inherited();
scribble_anim_wave(2, .1, .1);

alpha = 0;

//posição tela
width  = display_get_gui_width();
height = display_get_gui_height();

//controle pra tela
fundo = noone;
tempo = 0;




volta_vila = function()
{
    cria_transicao(rm_vila, SPAWN_X_VILA, SPAWN_Y_VILA);
}

tela_jornada = function()
{
    global.jornada_aberta = true;
    
    if (global.jornada_aberta)
    {
        //tirando a tecla
        with (obj_tecla) 
        {
        	estado = fim;
            
            if (estado == fim) other.acao = noone;
        }
        
        //desabilitando o player
        with (obj_player) estado = estado_desativado;
        
    }
    else
    {
        //habilitando o player
        with (obj_player) estado = estado_parado;
    }
    
}

//informações da tela
texto_minerios = function(_x, _y, _escala)
{
    //se n tiver nada
    if (array_length(global.mochila.itens) <= 0)
    {
        var _texto = "[wave][c_ltgrey]-- Mochila está vazia --[/]";
        texto_scribble(_x, _y, _texto, _escala,, 1, 1,, alpha);
        return;
    }
    
    var _qtd    = {};
    var _ordem  = [];
    
    //pegando a quantidade do item
    for (var i = 0; i < array_length(global.mochila.itens); i++) 
    {
        var _item = global.mochila.itens[i];
        
        //se for o primeiro minerio do mesmo tipo
        if (_qtd[$ _item] == undefined)
        {
            _qtd[$ _item] = 0;
            
            //colocando na ordem de desenho
            array_push(_ordem, _item);
        }
        
        //adicionando quantidade
        _qtd[$ _item]++;
    }
    
    //tamanho dos itens
    var _espaco = 170;
    var _tam = _espaco * (array_length(_ordem) - 1);
    
    //desenhando sprite e qtd
    for (var i = 0; i < array_length(_ordem); i++) 
    {
    	var _item = _ordem[i];
        var _minerio = global.minerios[$ _item];
        
        //posição
        var _xitem = _x + (i * _espaco) - (_tam / 2) - 20;
        var _yitem = _y;
        var _texto = string("x{0}", formata_numero(_qtd[$ _item]));
        
        //desenhando
        draw_sprite_ext(spr_minerios, _minerio.sprite, _xitem, _yitem, _escala + 2, _escala + 2, 0, c_white, alpha);
        texto_scribble(_xitem + 10, _yitem, _texto, _escala,,,,, alpha);
    }
}

texto_coluna = function(_x, _y, _escala)
{
    var _texto = string("Jornada:                   {0}", global.dados.run_atual);
    texto_scribble(_x, _y, _texto, _escala, _escala, 1, 1,, alpha);
    
    var _texto = string("Profundidade:              {0}", global.coluna_run);
    texto_scribble(_x, _y + 70, _texto, _escala, _escala, 1, 1,, alpha);
}

texto_tempo = function(_x, _y, _escala)
{
    //tempo
    var _total  = global.tempo_run div FPS;
    var _min    = _total div 60;
    var _seg    = _total % 60;
    var _ms     = (global.tempo_run % FPS) * 100 div FPS;
    
    //completando com zeros à esquerda
    var _txt_min = string_replace_all(string_format(_min, 2, 0), " ", "0");
    var _txt_seg = string_replace_all(string_format(_seg, 2, 0), " ", "0");
    var _txt_ms  = string_replace_all(string_format(_ms, 2, 0), " ", "0");
    
    var _tempo = string("Tempo:             {0}:{1}:{2}", _txt_min, _txt_seg, _txt_ms);
    texto_scribble(_x, _y, _tempo, _escala, _escala, 1, 1,, alpha);
}

botoes = function(_x, _y)
{
    if (!instance_exists(obj_btn_corda))
    {
        //botao de voltar pra vila
        var _voltar = instance_create_layer(_x, _y, layer, obj_btn_corda);
        _voltar.sprite_index = spr_btn_corda_vila;
        _voltar.texto = "Voltar pra Vila";
        
        //botao de reiniciar
        var _reinicio = instance_create_layer(_x + 450, _y, layer, obj_btn_corda);
        _reinicio.reiniciar = true;
        _reinicio.sprite_index = spr_btn_corda_reinicio;
        _reinicio.texto = "Reiniciar";
    }
}

infos = function()
{
    var _escala = 2; 
    
    //titulo
    texto_scribble(width / 2, 130, "Resumo da Jornada", _escala + 2, _escala + 2, 1, 1,, alpha);
    
    var _x = width / 2;
    var _y = 400;
    
    texto_minerios(_x, _y, _escala);
    _y += 130;
    texto_coluna(_x, _y, _escala);
    _y += 150;
    texto_tempo(_x, _y, _escala);
    _y += 200;
    botoes(_x - 120, _y);
}

//desenhando a tela
desenha_tela = function()
{
    if (!global.jornada_aberta) return;
    
    //desenhando blur
    shader_set(sh_blur);
    draw_surface_stretched_ext(application_surface, 0, 0, width, height, c_white, alpha);
    shader_reset();
    
    //desenhando retangulo preto
    draw_set_alpha(alpha / 2);
    draw_set_colour(c_black);
    draw_rectangle(0, 0, width, height, false);
    draw_set_colour(c_white);
    draw_set_alpha(1);
    
    infos();
    with (obj_btn_corda) desenha();
}



x_interacao = x;
y_interacao = y;
acao = tela_jornada;