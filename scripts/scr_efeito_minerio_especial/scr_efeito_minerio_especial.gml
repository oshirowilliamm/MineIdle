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

function desenha_especial(_sprite, _frame, _x, _y, _xscale, _yscale, _cor, _cor_minerio, _alpha = 1)
{
    //brilho atras
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_refinados_halo, _frame, _x, _y, _xscale, _yscale, 0, _cor_minerio, .7 * _alpha);
    gpu_set_blendmode(bm_normal);
    
    //minerio normal
    draw_sprite_ext(_sprite, _frame, _x, _y, _xscale, _yscale, 0, _cor, _alpha);
     
    //efeito do minerio
    sprite_rainbow(_sprite, _frame, _x, _y, _xscale, _yscale, _alpha);
}