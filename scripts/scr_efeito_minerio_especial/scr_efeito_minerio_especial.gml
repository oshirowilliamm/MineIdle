//desenha o sprite em rainbow
function sprite_rainbow(_sprite, _frame, _x, _y, _xscale, _yscale, _alpha = 1)
{
    //mudando a cor com o tempo
    var _matiz = (current_time / 10) % 256;
    
    //4 cores pra cada canto
    var _c1 = make_colour_hsv(_matiz, 180, 255);
    var _c2 = make_colour_hsv((_matiz + 10) mod 256, 180, 255);
    var _c3 = make_colour_hsv((_matiz + 20) mod 256, 180, 255);
    var _c4 = make_colour_hsv((_matiz + 30) mod 256, 180, 255);
    
    //tamanho da sprite
    var _width = sprite_get_width(_sprite);
    var _height = sprite_get_height(_sprite);
    
    //posição
    var _xx = _x - sprite_get_xoffset(_sprite) * _xscale;
    var _yy = _y - sprite_get_yoffset(_sprite) * _yscale;
    
    //desenhando
    gpu_set_blendmode(bm_add);
    draw_sprite_general(_sprite, _frame, 0, 0, _width, _height, _xx, _yy, _xscale, _yscale, 0, _c1, _c2, _c3, _c4, _alpha);
    gpu_set_blendmode(bm_normal);
}

//desenha o brilho atras
function brilho_atras(_x, _y, _xscale, _yscale, _cor, _alpha = 1)
{
    //tamanhos
    var _onda = ((sin(2 * current_time / 1000) + 1) / 2) / 2;
    var _scalex = _xscale / 4 + _onda;
    var _scaley = _yscale / 4 + _onda;
    
    //desenhando
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_circulo_luz_minerios, 0, _x, _y, _scalex, _scaley, 0, _cor, _alpha);
    gpu_set_blendmode(bm_normal);
}

function desenha_especial(_sprite, _frame, _x, _y, _xscale, _yscale, _cor, _alpha = 1)
{
    //minerio normal
    draw_sprite_ext(_sprite, _frame, _x, _y, _xscale, _yscale, 0, _cor, _alpha);
    
    //efeitos
    brilho_atras(_x, _y, _xscale, _yscale, _cor, 1);
    draw_sprite_ext(_sprite, _frame, _x, _y, _xscale, _yscale, 0, _cor, _alpha);
    sprite_rainbow(_sprite, _frame, _x, _y, _xscale, _yscale);
}