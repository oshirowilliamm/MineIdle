image_index = index;
hover = false;




mostra_nome = function()
{
    var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);
    
    if (_mouse_sobre)
    {
        texto_scribble(x - sprite_width / 2, y, texto, 1,, 2, 1);
    }
}

selecao = function()
{
    var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);
    
    if (_mouse_sobre)
    {
        global.cursor = 2;
        
        //som hover
        if (!hover)
        {
            toca_som(snd_hover, .1);
            hover = true;
        }
        
        if (global.mouse_hold)
        {
            //mouse segurando o botão
            tween_scale(1.2, tween_animation.flat, 30);
        }
        else
        {
            //mouse em cima
            tween_scale(2, tween_animation.back, 30);
        }
        
        //clicando
        if (global.mouse_released)
        {
            cria_transicao(destino);
            
            //som
            toca_som(snd_click, .1);   
        }
    }
    //normal
    else
    {
        tween_scale(1.5, tween_animation.back, 30);
        hover = false;
        apertado = false;
    }
}