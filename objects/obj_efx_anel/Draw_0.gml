gpu_set_blendmode(bm_add);
draw_sprite_ext(sprite_index, 0, x, y, escala, escala, 0, cor, alpha);
draw_set_alpha(alpha);
draw_circle_color(x, y, 30 * escala, cor, cor, true);
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);