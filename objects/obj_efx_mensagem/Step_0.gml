//seguindo o player
if (instance_exists(obj_player))
{
    x = obj_player.x;
    y = obj_player.yy - 20;
}


//diminuindo timer para começar a desaparecer
if (timer_alpha > 0) timer_alpha--;

//desaparecendo
if (timer_alpha <= 0)
{
    alpha = lerp(alpha, 0, .05);
}

//se destruindo ao desaparecer
if (alpha <= .1) instance_destroy();