xscale = escala.xscale;
yscale = escala.yscale;

draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, image_angle, image_blend, image_alpha);
desenha_rachaduras();
desenha_efeito_brilho();
desenha_brilho();