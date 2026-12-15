//efeitos
escala = new efeito_escala();

estado = "bloqueado"; //bloqueado / disponivel / comprado
pais = [];
dados = global.upgrades[$ upgrade];

info = noone;

//y para o efeito de subir
y_efeito = y;

//variavel pro som
hover = false;

//variavel pro giro
dest_angle = 240;




//metodos de inicializacao
busca_pai = function()
{
    //rodando os meus filhos
    for (var i = 0; i < array_length(filhos); i++)
    {
        var _filho = filhos[i];
        
        //se o filho existe
        if (instance_exists(_filho))
        {
            //colocando eu como pai dele
            array_push(_filho.pais, id);
        }
    }
}

checa_estado = function()
{
    //se chegou no level maximo
    if (dados.level_atual >= dados.level_max)
    {
        estado = "maximo";
    }
    //se n chegou no level maximo
    else
    {
        //se n tem pai, é o primeiro upgrade
        if (array_length(pais) <= 0)
        {
            estado = "disponivel";
        }
        //se tem, começa bloqueado
        else
        {
            estado = "bloqueado";
            
            //se o pai dele foi comprado uma vez, fica disponivel
            for (var i = 0; i < array_length(pais); i++)
            {
                if (pais[i].dados.level_atual > 0)
                {
                    estado = "disponivel";
                    break;
                }
            }
        }
    }
}

//metodos de interação
comprando = function()
{
    //se esta disponivel
    if (estado == "disponivel")
    {
        var _custo_atual = dados.get_custo();
        
        //comprando
        if (global.dados.moeda >= _custo_atual)
        {
            //tirando dinheiro
            global.dados.moeda -= _custo_atual;
            
            //sobe de level
            dados.level_atual++;
            
            //atualizando o estado, pra verificar o level
            checa_estado();
            
            //som
            audio_stop_sound(snd_compra_upgrade);
            toca_som(snd_compra_upgrade, .2);
            
            //efeitos
            escala.squash(.6, 1.5);
            y_efeito = ystart - 25;
        }
    }
}

cria_info = function()
{
    //so mostra se n esta bloqueado
    if (estado == "bloqueado") return;
    
    var _struct = {dados_upgrade: dados, id_upgrade: upgrade};
    info = instance_create_depth(x, y, -999, obj_upgrade_info, _struct);
}

selecao = function()
{
    var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);
    
    if (_mouse_sobre)
    {
        //hover 
        if (!hover)
        {
            toca_som(snd_hover, .1);
            hover = true;
        }
        
        //girando
        image_angle = lerp(image_angle, dest_angle, .1);
        
        //efeitos
        escala.atualiza(1.2);
        y_efeito = lerp(y_efeito, ystart - 20, .1);
        
        //criando a info do upgrade
        if (!instance_exists(info))
        {
            cria_info();
        }
        //se eu voltar com o mouse, ele para de se destruir
        else
        {
            info.destroi = false;
        }
        
        //evento de compra do upgrade
        if (global.mouse_pressed) comprando();
    }
    else
    {
        //retornando efeitos
        escala.retorna();
        y_efeito = lerp(y_efeito, ystart, .1);
        hover = false;
        
        //voltando
        image_angle = lerp(image_angle, 0, .1);
        
        //destruindo a info
        if (instance_exists(info))
        {
            info.destroi = true;
        }
    }
}

//metodos de desenho
desenha_linha_tracejada = function(_x1, _y1, _x2, _y2, _grossura, _cor, _tam = 1)
{
    var _dist = point_distance(_x1, _y1, _x2, _y2);
    var _dir = point_direction(_x1, _y1, _x2, _y2);
    
    //deslocamento 
    var _dx = lengthdir_x(_tam, _dir);
    var _dy = lengthdir_y(_tam, _dir);
    
    //posição
    var _desenhar = true;
    var _xx = _x1;
    var _yy = _y1;
    
    for (var i = 0; i < _dist; i += _tam)
    {
        var _xprox = _xx + _dx;
        var _yprox = _yy + _dy;
        
        //limitando a distancia
        if (i + _tam > _dist)
        {
            _xprox = _x2;
            _yprox = _y2;
        }
        
        //desenhando a parte da linha
        if (_desenhar)
        {
            draw_line_width_color(_xx, _yy, _xprox, _yprox, _grossura, _cor, _cor);
        }
        
        //avancando para a prox parte
        _xx += _dx;
        _yy += _dy;
        _desenhar = !_desenhar;
    }
}

cor_linha = function(_filho)
{
    //variaveis pra linha
    var _cor = c_white;
    var _tracejado = false;
    
    //mudando a cor da linha
    if (dados.level_atual > 0)
    {
        //padrão (tracejado)
        _cor = c_white;
        _tracejado = true;
        
        //cor quando foi comprado   
        if (_filho.dados.level_atual > 0)
        {
            _cor = cor_upgrade_compra;
            _tracejado = false;
            
            //cor quando n tem dinheiro suficiente
            if (global.dados.moeda < _filho.dados.get_custo())
            {
                _cor = cor_upgrade_bloqueado;
                _tracejado = false;
            }
        }
        
        //cor do level max
        if (_filho.dados.level_atual >= _filho.dados.level_max)
        {
            _cor = cor_upgrade_max;
            _tracejado = false;
        }
    }
    
    var _cor_borda = merge_colour(_cor, c_black, .3);
    
    return
    {
        cor: _cor,
        cor_borda: _cor_borda,
        tracejado: _tracejado
    }
}

desenha_conexao = function()
{
    //so mostra a linha se foi comprado
    if (dados.level_atual <= 0) return;
    
    for (var i = 0; i < array_length(filhos); i++)
    {
        var _filho = filhos[i];
        
        if (!instance_exists(_filho)) continue;
        
        //cores
        var _linha = cor_linha(_filho);
        var _cor = _linha.cor;
        var _cor_borda = _linha.cor_borda;
        
        //variaveis da linha
        var _tracejado = _linha.tracejado;
        var _grossura = 2;
        var _tam = 15;
        
        //distancia e direção do pai pro filho
        var _dist = point_distance(x, y_efeito, _filho.x, _filho.y_efeito);
        var _dir = point_direction(x, y_efeito, _filho.x, _filho.y_efeito);
        
        //calculando raio com base na escala
        var _base       = sprite_get_width(spr_upgrade_fundo) / 2;
        var _raio_pai   = _base * escala.xscale;
        var _raio_filho = _base * _filho.escala.xscale;
        
        //posição inicial
        var _xinicial = x + lengthdir_x(_raio_pai, _dir);
        var _yinicial = y_efeito + lengthdir_y(_raio_pai, _dir);
        
        //posição final
        var _dist_final = max(0, _dist - _raio_filho);
        var _xfinal = x + lengthdir_x(_dist_final, _dir);
        var _yfinal = y_efeito + lengthdir_y(_dist_final, _dir);
        
        //linha tracejada
        if (_tracejado)
        {
            var _oscilacao = sin(current_time / 300) * 1.5;
            var _alpha = .7 + sin(current_time / 300) * .3;
            
            draw_set_alpha(_alpha);
            desenha_linha_tracejada(_xinicial, _yinicial, _xfinal, _yfinal, _grossura * 2 + _oscilacao, _cor, _tam);
            draw_set_alpha(1);
        }
        //linha normal
        else
        {
            //borda
            draw_line_width_color(_xinicial, _yinicial, _xfinal, _yfinal, _grossura * 2, _cor_borda, _cor_borda);
            //linha
            draw_line_width_color(_xinicial, _yinicial, _xfinal, _yfinal, _grossura, _cor, _cor);
        }
    }
}

desenha_upgrade = function()
{
    //se tiver bloqueado,  n mostra nada
    if (estado == "bloqueado") return;
    
    //cor padrão
    var _cor = cor_upgrade_compra;
    var _alpha = 1;
    
    //cor do level max
    if (dados.level_atual >= dados.level_max)
    {
        _cor = cor_upgrade_max;
    }
    else
    {
        //cor quando n tem dinheiro suficiente
        if (global.dados.moeda < dados.get_custo())
        {
            _cor = cor_upgrade_bloqueado;
            _alpha = .5;
        }
    }
    
    var _xscale = image_xscale * escala.xscale;
    var _yscale = image_yscale * escala.yscale;
    
    //brilho
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_upgrade_fundo_halo, 0, x, y_efeito, _xscale, _yscale, 0, _cor, .2);
    gpu_set_blendmode(bm_normal);
    
    //desenhando o upgrade
    draw_sprite_ext(sprite_index, image_index, x, y_efeito, _xscale, _yscale, image_angle, _cor, _alpha);
    draw_sprite_ext(spr_upgrade, dados.sprite, x, y_efeito, _xscale, _yscale, 0, c_white, _alpha);
}




//DEBUG
debug_linha_tela = function()
{
    var _w = display_get_gui_width();
    var _h = display_get_gui_height();
    
    draw_line(_w / 2, 0, _w /2, _h); //vertical
    draw_line(0, _h /2, _w, _h / 2); //horizontal
}