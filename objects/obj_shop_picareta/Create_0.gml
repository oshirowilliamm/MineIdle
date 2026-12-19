scribble_anim_wave(2, .1, .1);

image_index = index;
escala = 3;
escala_botao = new efeito_escala();

//dados da picareta
picareta = global.tipos_picareta[index];
status = "";
eh_barra = string_pos("_refinado", picareta.minerio) > 0;

//variaveis de posição
x_dest = 110;
y_base = ystart;
y_efeito = 0;
y_pedestal = y;
pos = 0;

//variavel do efeito y
onda = false;

//variavel de efeito do botão
botao_efx = 0;

//variaveis pro som
hover_picareta  = false;
hover_botao     = false;




status_picareta = function()
{
    if (picareta.comprada)
    {
        status = "comprada";
    }
    else if (index == obj_carrossel_picareta.proxima())
    {
        status = "proxima";
    }
    else
    {
        status = "bloqueada";
    }
}

posicao = function()
{
    //indo pro lugar certo
    var _carrossel = obj_carrossel_picareta;
    pos = index - _carrossel.vendo;
    var _lugar = _carrossel.centro + pos * _carrossel.espaco;
    
    x = lerp(x, _lugar, .1);
    
    //ajustando y
    if (pos == 0)
    {
        y_base = lerp(y_base, ystart - 20, .1);
        y_pedestal = lerp(y_pedestal, ystart - 20, .1);
    }
    else
    {
        y_base = lerp(y_base, ystart, .1);
        y_pedestal = lerp(y_pedestal, ystart, .1);
    }
}

selecao = function()
{
    var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);
    
    if (_mouse_sobre)
    {
        //som do hover
        if (!hover_picareta)
        {
            toca_som(snd_hover, .1);
            hover_picareta = true;
        }
        
        //mouse segurando o botão
        if (global.mouse_hold)
        {
            tween_scale(escala - .2, tween_animation.flat, 30);
        }
        //mouse em cima
        else
        {
            //efeito
            tween_scale(escala + .5, tween_animation.back, 30);
            y_efeito = lerp(y_efeito, -20, .1);
        }
        
        //clicando
        if (global.mouse_released)
        {
            //mandando a picareta pro centro
            obj_carrossel_picareta.vendo = index;
            
            //som
            toca_som(snd_click, .1);
        }  
    }   
    //normal
    else
    {
        tween_scale(escala, tween_animation.back, 30);
        y_efeito = lerp(y_efeito, 0, .1);
        hover_picareta = false;
        apertado_picareta = false;
    }
}

me_desenhando = function()
{
    switch (status) 
    {
        case "comprada":
            draw_self();
        break;
        
        case "proxima":
            draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_gray, image_alpha);
        break;                                                 
        
        case "bloqueada":                                     
            shader_set(sh_muda_cor);
            draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, image_alpha);
            shader_reset();
        break;  
    }
}

//desenhando as infos
interacao_botao = function(_mouse_sobre)
{
    if (_mouse_sobre)
    {
        //som do hover
        if (!hover_botao && global.nivel_picareta != index)
        {
            toca_som(snd_hover, .1);
            hover_botao = true;
        }
        
        //mouse segurando o botão
        if (global.mouse_hold)
        {
            if (global.nivel_picareta != index)
            {
                global.cursor = 2;
                escala_botao.atualiza(.9,, 1);
            }
        }
        //mouse em cima
        else
        {
            if (global.nivel_picareta != index)
            {
                global.cursor = 2;
                
                //efeitos
                botao_efx = lerp(botao_efx, -30, .1);
                escala_botao.atualiza(1.1);
            }
            else
            {
                botao_efx = lerp(botao_efx, 0, .1); 
                escala_botao.retorna();
            }
        }
        
        //clicando
        if (global.mouse_released)
        {
            //comprando
            if (picareta.comprada == false)
            {
                var _minerio = eh_barra ? global.inventario_global.refinados : global.inventario_global.minerios;
                var _barra_atual = _minerio[$ picareta.minerio] ?? 0;
                
                if (_barra_atual >= picareta_preco(picareta))
                {
                    //tirando o valor do inventario
                    _minerio[$ picareta.minerio] -= picareta_preco(picareta);
                    
                    //avisando q foi comprada
                    picareta.comprada = true;
                    
                    //equipando tbm
                    global.nivel_picareta = index;
                    global.picareta = global.tipos_picareta[global.nivel_picareta];
                    
                    //som
                    toca_som(snd_cha_ching);
                }
            }
            //equipando
            else if (global.nivel_picareta != index)
            {
                global.nivel_picareta = index;
                global.picareta = global.tipos_picareta[global.nivel_picareta];
                
                //som
                toca_som(snd_click, .1);
            }
        }  
    }
    else
    {
        //efeitos
        botao_efx = lerp(botao_efx, 0, .1); 
        escala_botao.retorna();
        hover_botao = false;
    }
}

botao_comprar = function(_y)
{
    //variaveis base
    var _w = 250;
    var _h = 80;
    var _wcaixa = _w * escala_botao.xscale;
    var _hcaixa = _h * escala_botao.yscale;
    var _xcaixa = display_get_gui_width() / 2 - _wcaixa / 2;
    var _ycaixa = _y - _hcaixa / 2;
    
    //interação
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _mouse_sobre = point_in_rectangle(_mx, _my, _xcaixa, _ycaixa, _xcaixa + _w, _ycaixa + _h);
    
    interacao_botao(_mouse_sobre);
    
    //desenhando a caixa
    draw_sprite_stretched(spr_botao_comprar, 0, _xcaixa, _ycaixa + botao_efx, _wcaixa, _hcaixa);
    
    _y += botao_efx;
    var _x = _xcaixa + _wcaixa / 2;
    
    //se a picareta ja foi adquirida
    if (picareta.comprada)
    {
        //se esta equipada
        if (global.nivel_picareta == index)
        {
            var _texto = string("[wave][c_gray]EQUIPADA[/]");
            texto_scribble(_x, _y, _texto, 2 * escala_botao.xscale,, 1, 1);
        }
        //se n ta equipada
        else
        {
            var _texto = string("[wave][cor_positivo]EQUIPAR[/]");
            texto_scribble(_x, _y, _texto, 2 * escala_botao.xscale,, 1, 1);
        }
    }
    //se a picareta não foi adquirida
    else
    {
        var _minerio     = eh_barra ? global.inventario_global.refinados : global.inventario_global.minerios;
        var _barra_atual = _minerio[$ picareta.minerio] ?? 0;
        
        //cor e sprite
        var _cor        = _barra_atual >= picareta_preco(picareta) ? "cor_positivo" : "cor_negativo";
        var _minerio    = global.minerios[$ picareta.minerio].sprite;
        var _sprite     = eh_barra ? spr_refinados : spr_minerios;
        
        var _texto = string("[wave][scale, 2][{3}, {1}][/scale] [{2}]{0}[/]", picareta_preco(picareta), _minerio, _cor, _sprite);
        texto_scribble(_x, _y, _texto, 2 * escala_botao.xscale,, 1, 1);
    }
}

mostra_info = function()
{
    if (pos == 0 && status != "bloqueada")
    {
        var _wcaixa = 800;
        var _hcaixa = 300;
        var _xcaixa = display_get_gui_width() / 2 - _wcaixa / 2;
        var _y = display_get_gui_height() / 2 - _hcaixa - 120;
        var _yfundo = _y + _hcaixa; 
        
        draw_sprite_stretched(spr_caixa_gui, 0, _xcaixa, _y, _wcaixa, _hcaixa);
        
        //nome
        var _xnome = _xcaixa + _wcaixa / 2;
        var _texto = string("[rainbow]{0}[/]", picareta.nome);
        texto_scribble(_xnome, _y, _texto, 3,, 1, 1);
        
        //dano
        _y += 70;
        _texto = string("Dano: {0}", picareta.dano);
        texto_scribble(_xnome, _y, _texto, 2,, 1, 1);
        
        //cooldown
        _y += 50;
        _texto = string("Cooldown: {0}", picareta.cooldown);
        texto_scribble(_xnome, _y, _texto, 2,, 1, 1);
        
        botao_comprar(_yfundo - 80);
    }
}