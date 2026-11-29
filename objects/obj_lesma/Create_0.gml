event_inherited();

estado = noone;

//custo pra desbloqueio
custo_desbloqueio = 100;

//variavel da animação da boca
boca_aberta = false;
tempo_boca = 12;
timer_boca = 0; 

//variaveis do desenho
desenho = false;
escala = global.escala_hud;
alpha = 0;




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
    if (!instance_exists(obj_botao_voltar))
    {
        var _voltar = instance_create_layer(0, 0, "HUD", obj_botao_voltar);
        _voltar.lesma = true;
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

//definindo estado
estado = parada;

//metodos para desbloquear a refinação
desbloqueia = function()
{
    //desbloqueando
    global.refinacao_bloqueada = false;
    
    //gastando a pedra
    global.inventario_global.minerios[$ global.pedra_atual] -= custo_desbloqueio;
}

estado_atual = function()
{
    //se ta bloqueada, faz desbloquear
    if (global.refinacao_bloqueada)
    {
        var _pedra_atual = global.inventario_global.minerios[$ global.pedra_atual] ?? 0;
        
        //se eu tenho pedras pra comprar, habilita o E
        acao = _pedra_atual >= custo_desbloqueio ? desbloqueia : noone;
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
    if (global.refinacao_bloqueada)
    {
        scribble_anim_wave(2, .1, .05);
        
        //sombra
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, .9);
        
        //pegando o valor do custo e da pedra atual
        var _dados = global.minerios[$ global.pedra_atual];
        var _pedra_atual = global.inventario_global.minerios[$ global.pedra_atual] ?? 0;
        
        //mudando a cor de acordo com as pedras q tenho
        var _cor_pedra = (_pedra_atual >= custo_desbloqueio)
            ? "[cor_positivo]"
            : "[cor_negativo]";
        
        var _y = y - 80;
        
        //sprite da pedra
        var _sprite = string("[wave][scale, 1.5][{0},{1}][/]", spr_minerios, _dados.sprite);
        texto_scribble(x, _y, _sprite, 1, 1, 1);
        
        //texto do custo
        var _texto  = string("[wave]{2}{1}[/c] / {0}[/wave]", custo_desbloqueio, _pedra_atual, _cor_pedra);
        texto_scribble(x, _y + 30, _texto, 1, 1, 1);
    }
}

desenha_slots = function()
{
    if (!instance_exists(obj_refinaria)) return;
    
    //efeito de aparecer os slots
    if (desenho || array_length(obj_refinaria.fila) > 0)
    {
        alpha = lerp(alpha, .8, .1);
    }
    else
    {
        alpha = lerp(alpha, 0, .1);
    }
    
    //desenhando os slots
    var _w = 28 * upgrade_valor("espacos_barriga") + 4;
    var _h = sprite_get_height(spr_slot_refinacao);
    var _x = x - _w / 2;
    var _y = y - 55;
    
    draw_sprite_stretched_ext(spr_slot_refinacao, 0, _x, _y, _w, _h, c_white, alpha);
    
    //desenhando os minerios
    for (var i = 0; i < array_length(obj_refinaria.fila); i++)
    {
        var _slot = obj_refinaria.fila[i];
        
        //so mostra se tiver o qtd visual
        if (_slot.qtd_visual > 0)
        {
            //desenhando item
            var _xitem = _x + 16 + 28 * i;
            var _yitem = _y + 14;
            
            draw_sprite_ext(_slot.sprite, _slot.index, _xitem, _yitem, 1, 1, 0, c_white, alpha);
            texto_scribble(_xitem + 7, _yitem, _slot.qtd_visual, .5,, 1);
            
            if (i == obj_refinaria.indice_digestao)
            {
                //pegando o valor da barra
                var _digestao = obj_refinaria.timer_digestao / obj_refinaria.tempo_digestao;
                
                //desenhando a barra
                var _wbar = sprite_get_width(spr_barra_refinacao);
                var _hbar = sprite_get_height(spr_barra_refinacao);
                var _xbar = _x + 3;
                var _ybar = _y + 24;
                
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