escala = new efeito_escala();

stamina_max = global.stamina_max;

//stamina que vai ser mostrada
stamina_desenhada = 0;

//efeito da stamina branca atras
stamina_branca = 0;
tempo_branca = .6 * FPS;
timer_branca = tempo_branca;

//bloco para o squash
bloco_atual = 0;

//cores
cor_base = cor_stamina;
cor_atual = cor_base;

//variaveis da borda vermelha
fase = 0
alpha = 0;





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

//checa o valor maximo da stamina o tempo todo
checa_stamina_max = function()
{
    stamina_max = global.stamina_max * (1 + upgrade_valor("stamina") / 100);
}

//efeitos
efeito_squash_stamina = function(_blocos)
{
    //efeito de squash
    if (_blocos < bloco_atual)
    {
        //escala.squash(1.2, .8);
        timer_branca = tempo_branca;
    }
    
    bloco_atual = _blocos;
    
    escala.retorna();
}

efeito_cor = function()
{
    //ficando vermelho
    var _forca = clamp(1 - global.dados.stamina_atual / (global.stamina_limite + 10), 0, 1);
    cor_base = merge_colour(cor_stamina, cor_negativo, _forca);
    
    //cor_atual
    cor_atual = merge_colour(cor_atual, cor_base, .07);
}

efeito_barra_branca = function(_stamina)
{
    //efeito da barra branca
    if (timer_branca > 0)
    {
        timer_branca--;
    }
    else
    {
        stamina_branca = lerp(stamina_branca, _stamina, .08);
    }
}

efeito_shake = function()
{
    var _shake = 0;
    
    //começa a tremer
    if (global.dados.stamina_atual <= global.stamina_limite)
    {
        _shake = random_range(-2, 2);
    }
    
    return _shake;
}

//efeito do critico stamina
recupera_stamina = function()
{
    //efeito
    cor_atual = c_white;
    escala.squash(1.2, 1.3);
    
    //recupera 10% de stamina
    var _porc = stamina_max * .1;
    global.dados.stamina_atual = min(global.dados.stamina_atual + _porc, stamina_max);
}

//desenho da stamina
infos = function(_xbar, _ybar, _width)
{
    var _mouse_sobre = mouse_sobre_ui(_xbar, _ybar, spr_barra_stamina, _width / sprite_get_width(spr_barra_stamina), 1);
    
    if (_mouse_sobre)
    {
        //posição
        var _x = device_mouse_x_to_gui(0);
        var _y = _ybar + 65;
        var _xscale = 2 * escala.xscale;
        var _yscale = 2 * escala.yscale;
        
        //pegando o valor
        var _stamina_atual  = formata_numero(round(global.dados.stamina_atual));
        var _stamina_max    = formata_numero(stamina_max);
        var _texto = string("[wheel]{0} / {1}[/]", _stamina_atual, _stamina_max);
        
        //texto
        texto_scribble(_x, _y, _texto, _xscale, _yscale, 1, 1);
    }
}

desenha_stamina = function()
{
    //so desenha na mina
    if (!array_contains(global.rooms_mina, room)) return;
    
    //pegando valor da stamina descendo em blocos
    var _passo      = .05;
    var _fracao     = global.dados.stamina_atual / stamina_max;
    var _blocos     = ceil(_fracao / _passo);
    var _stamina    = min(_blocos * _passo, 1);
    stamina_desenhada = lerp(stamina_desenhada, _stamina, .1);
    
    //efeitos
    efeito_cor();
    efeito_squash_stamina(_blocos)
    efeito_barra_branca(_stamina);
    
    var _str = string("desenho: {0}, stamina: {1}", stamina_desenhada, _stamina);
    
    //pegando o tamanho da barra
    var _niveis = global.upgrades.stamina.level_atual + global.upgrades.stamina2.level_atual + global.upgrades.stamina3.level_atual;
    var _width = ((sprite_get_width(spr_barra_stamina) * 3) + _niveis * 50) * escala.xscale;
    var _height = (sprite_get_height(spr_barra_stamina) + 3) * escala.yscale;
    
    //posição
    var _shake = efeito_shake();
    var _x = (display_get_gui_width() / 2) - (_width / 2) + _shake;
    var _y = 40 + _shake;
    
    //desenhando a barra
    draw_sprite_stretched(spr_barra_stamina, 1, _x, _y, _width, _height);
    draw_sprite_stretched_ext(spr_barra_stamina, 3, _x, _y, _width * stamina_branca, _height, c_white, 1);
    draw_sprite_stretched_ext(spr_barra_stamina, 2, _x, _y, _width * stamina_desenhada, _height, cor_atual, 1);
    draw_sprite_stretched(spr_barra_stamina, 0, _x, _y, _width, _height);
    
    //mostrando infos quando o mouse tiver em cima
    infos(_x, _y, _width);
}

//borda vermelha
borda_vermelha = function()
{
    //se ta desmaiando, apaga
    if (player_desmaio())
    {
        alpha = lerp(alpha, 0, .05);
    }
    //estamina acabando, começa o pulso
    else if (global.dados.stamina_atual <= global.stamina_limite)
    {
        var _forca  = 1 - global.dados.stamina_atual / global.stamina_limite;
        var _vel    = 160 - _forca * 20;
        fase        += 15 / _vel;
        var _onda   = (sin(fase) + 1) / 2;
        
        alpha = _forca * lerp(.4, 1, _onda) * .5;
    }
    //apagando
    else
    {
        alpha = 0;
    }
}

desenha_borda_vermelha = function()
{
    if (!array_contains(global.rooms_mina, room)) return;
    
    var _w = display_get_gui_width();
    var _h = display_get_gui_height();
    draw_sprite_stretched_ext(spr_borda_vermelha, 0, 0, 0, _w, _h, cor_negativo, alpha);
}
