escala = lerp(escala, 2.5, .1);
alpha  = lerp(alpha, 0, .08);

if (alpha <= .1) instance_destroy();