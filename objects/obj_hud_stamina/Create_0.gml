escala = new efeito_escala();
stamina_desenhada = 0;
bloco_atual = 9;
cor = cor_stamina;



efeito = function(_blocos)
{
    //efeito de squash
    if (_blocos < bloco_atual)
    {
        escala.squash(1.2, .8);
    }
    
    bloco_atual = _blocos;
    
    escala.retorna();
    
    //cor
    cor = merge_colour(cor, cor_stamina, .07);
}

efeito_shake = function(_bloco)
{
    var _shake = 0;
    
    //se chegar no 5 bloco, começa a tremer
    if (_bloco <= 4)
    {
        _shake = random_range(-2, 2);
    }
    
    return _shake;
}

recupera_stamina = function()
{
    //efeito
    cor = c_white;
    escala.squash(1.2, 1.3);
    
    //recupera 10% de stamina
    var _porc = upgrade_valor("stamina") * .1;
    global.dados.stamina_atual = min(global.dados.stamina_atual + _porc, upgrade_valor("stamina"));
}

infos = function(_xbar, _ybar)
{
    var _mouse_sobre = mouse_sobre_ui(_xbar, _ybar, spr_barra_stamina);
    
    if (_mouse_sobre)
    {
        var _x = device_mouse_x_to_gui(0) + 25;
        var _y = 90;
        var _texto = string("[wheel]{0} / {1}[/]", round(global.dados.stamina_atual), upgrade_valor("stamina"))
        
        texto_scribble(_x - 20, _y, _texto,,, 1, 1);
    }
}

desenha_stamina = function()
{
    //so desenha na mina
    if (!array_contains(global.rooms_mina, room)) return;
    
    //pegando valor da stamina e dividindo em blocos
    var _porc = clamp(global.dados.stamina_atual / upgrade_valor("stamina"), 0, 1);
    var _porc_blocos = ceil(_porc * 9);
    stamina_desenhada = lerp(stamina_desenhada, _porc_blocos / 9, .1);
    
    //efeitos
    efeito(_porc_blocos);
    
    //aplicando a escala na largura
    var _base_w = sprite_get_width(spr_barra_stamina);
    var _base_h = sprite_get_height(spr_barra_stamina) + 5;
    var _width  = _base_w * escala.xscale;
    var _height = _base_h * escala.yscale;
    
    //posição
    var _shake = efeito_shake(_porc_blocos);
    var _x = (display_get_gui_width() / 2) - (_width / 2) + _shake;
    var _y = 30 + ((_base_h - _height) / 2) + _shake;
    
    //desenhando a barra
    draw_sprite_stretched(spr_barra_stamina, 1, _x, _y, _width, _height);
    draw_sprite_stretched_ext(spr_barra_stamina, 2, _x, _y, _width * stamina_desenhada, _height, cor, 1);
    draw_sprite_stretched(spr_barra_stamina, 0, _x, _y, _width, _height);
    
    //mostrando infos quando o mouse tiver em cima
    infos(_x, _y)
}
