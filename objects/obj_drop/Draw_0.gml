//sombra
var _y = y - sprite_yoffset + sprite_height;
draw_sprite_ext(spr_sombra, 0, x, _y, .5, .5, 0, c_white, .25);

//me desenhando com gravidade
//se n for especial
if (string_pos("especial", tipo_item) <= 0)
{
    draw_sprite_ext(sprite_index, image_index, x, y + z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
//se for especial
else
{
    desenha_especial(sprite_index, image_index, x, y + z, image_xscale, image_yscale, image_blend, global.minerios[$ tipo_item].cor, image_alpha);
}