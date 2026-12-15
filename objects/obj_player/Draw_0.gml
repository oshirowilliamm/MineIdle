//me desenhando
draw_sprite_ext(sprite_index, image_index, x, y, escala.xscale * dir, escala.yscale, image_angle, image_blend, image_alpha);

//efeito de brilho
if (alpha_brilho > 0)
{
    shader_set(sh_muda_cor);
    draw_sprite_ext(sprite_index, image_index, x, y, escala.xscale * dir, escala.yscale, image_angle, cor_brilho, alpha_brilho);
    shader_reset();
}   


if (keyboard_check_pressed(ord("G"))) cria_grade();

if (grade != noone)
{
    draw_set_alpha(.3);
    mp_grid_draw(grade);
    draw_set_alpha(1);
}