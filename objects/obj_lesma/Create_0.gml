event_inherited();

estado = noone;

//variavel da animação da boca
boca_aberta = false;
tempo_boca = 12;
timer_boca = 0; 

//variaveis do desenho
desenho = false;
escala = global.escala_hud;
alpha = 0;

//posição dos slots
slot_pos = 
[
    [[2, -51]], 
    [[16, -48], [-15, -41]],
    [[-31, -49], [-17, -24], [5, -49], [22, -21], [37, -54], [58, -31]],
    [[-31, -49], [-17, -24], [5, -49], [22, -21], [37, -54], [58, -31]],
    [[-31, -49], [-17, -24], [5, -49], [22, -21], [37, -54], [58, -31]],
    [[-31, -49], [-17, -24], [5, -49], [22, -21], [37, -54], [58, -31]],
]




//entrando e saindo da interface
entra_refinacao = function()
{
    //desativando player
    obj_player.estado = obj_player.estado_desativado;
    
    //avisando que a refinação está aberta
    global.refinacao_aberta = true;
    
    //ativando o desenho do slot
    desenho = true;
    
    //criando o voltar
    if (!instance_exists(obj_voltar))
    {
        var _voltar = instance_create_layer(0, 0, "HUD", obj_voltar);
        _voltar.lesma = true;
        _voltar.texto_tutorial = ["Voltar", "Refinar Minério"];
        _voltar.sprite_tutorial = [spr_esc, spr_mouse_left];
    }
}

sai_refinacao = function()
{
    obj_player.estado = obj_player.estado_parado;
    global.refinacao_aberta = false;
    desenho = false;
}

//estados
parada = function()
{
    sprite_index = spr_lesma_parada;
    image_speed = 1;
    
    //indo pro estado de abrindo a boca
    if (boca_aberta)
    {
        estado = abrindo_boca;
        image_index = 0;
    }
}

abrindo_boca = function()
{
    sprite_index = spr_lesma_abrindo_boca;  
    
    if (timer_boca > 0) timer_boca--;
    
    //deixando a boca aberta
    if (boca_aberta || instance_exists(obj_minerio_boca))
    {
        timer_boca = tempo_boca;
    }
    
    //abrindo a boca
    if (timer_boca > 0)
    {
        //animação ate a boca abrir
        image_speed = 1.5;
        
        if (image_index > 5)
        {
            image_index = 5;
        }
    }
    //fechando a boca
    else
    {
        image_speed = -1;
        
        if (image_index <= 1) 
        {
            estado = parada;
        }
    }
}

cagando = function()
{
    sprite_index = spr_lesma_cagando;
    
    if (image_index >= image_number - 1)
    {
        estado = parada;
    }
}

//definindo estado
estado = parada;

//metodos para desbloquear a refinação
estado_atual = function()
{
    //se ta bloqueada, n tem ação
    if (!upgrade_valor("desbloqueia_lesma"))
    {
        acao = noone;
    }   
    //se desbloqueou, roda o estado da lesma
    else
    {
        //se a refinação está fechada, habilita o E
        acao = !global.refinacao_aberta ? entra_refinacao : noone;
        
        //estado da lesma
        estado();
        
        //fechando a boca sempre q n tiver nada impedindo
        boca_aberta = false;
    }
}

//draw
desenha_lesma = function()
{
    draw_self();
    
    //loja bloqueada
    if (!upgrade_valor("desbloqueia_lesma"))
    {
        //sombra
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, .9);
    }
}

desenha_slots = function()
{
    if (!instance_exists(obj_refinaria)) return;
    
    //efeito de aparecer os slots
    if (desenho || array_length(global.fila_lesma) > 0)
    {
        alpha = lerp(alpha, .8, .1);
    }
    else
    {
        alpha = lerp(alpha, 0, .1);
    }
    
    //desenhando os slots
    var _frame = upgrade_valor("espacos_barriga") - 1;
    
    draw_sprite_ext(spr_slot_refinacao, _frame, x, y, image_xscale, image_yscale, 0, c_white, alpha);
    
    //desenhando os minerios
    for (var i = 0; i < array_length(global.fila_lesma); i++)
    {
        var _slot = global.fila_lesma[i];
        
        //so mostra se tiver o qtd visual
        if (_slot.qtd_visual > 0)
        {
            //desenhando item
            var _pos = slot_pos[_frame][i];
            var _xitem = x + _pos[0] * image_xscale;
            var _yitem = y + _pos[1] * image_yscale;
            
            draw_sprite_ext(_slot.sprite, _slot.index, _xitem, _yitem, 1, 1, 0, c_white, alpha);
            texto_scribble(_xitem + 7, _yitem, formata_numero(_slot.qtd_visual), .5,, 1);
            
            if (i == obj_refinaria.indice_digestao)
            {
                //pegando o valor da barra
                var _digestao = obj_refinaria.timer_digestao / obj_refinaria.tempo_digestao;
                
                //desenhando a barra
                var _wbar = sprite_get_width(spr_barra_refinacao);
                var _hbar = sprite_get_height(spr_barra_refinacao);
                var _xbar = _xitem - _wbar / 2 + 1;
                var _ybar = _yitem + 10;
                
                draw_sprite_stretched_ext(spr_barra_refinacao, 1, _xbar, _ybar, _wbar, _hbar, c_white, alpha);
                draw_sprite_stretched_ext(spr_barra_refinacao, 2, _xbar, _ybar, _wbar * _digestao, _hbar, cor_positivo, alpha);
                draw_sprite_stretched_ext(spr_barra_refinacao, 0, _xbar, _ybar, _wbar, _hbar, c_white, alpha);
            }
        }
    }
}



//criando a refinaria
if (!instance_exists(obj_refinaria))
{
    instance_create_depth(x, y, 0, obj_refinaria);
}