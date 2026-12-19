//me desenhando
draw_sprite_ext(sprite_index, image_index, x, y, escala.xscale * dir, escala.yscale, image_angle, image_blend, image_alpha);

//efeito de brilho
if (alpha_brilho > 0)
{
    shader_set(sh_muda_cor);
    draw_sprite_ext(sprite_index, image_index, x, y, escala.xscale * dir, escala.yscale, image_angle, cor_brilho, alpha_brilho);
    shader_reset();
}   

texto_scribble(x, y, texto("upg_dano_desc"), .5)

//debug desenhando o path
//if (grade != noone) draw_path(path, x_inicio, y_inicio, true);