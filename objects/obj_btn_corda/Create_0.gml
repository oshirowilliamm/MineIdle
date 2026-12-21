escala = new efeito_escala();
image_alpha = 0;

texto = "";
scale = 4;
reiniciar = false;




selecao = function()
{
    var _sobre = mouse_sobre_ui(x, y, sprite_index, scale * escala.xscale, scale * escala.yscale);
    
    if (_sobre)
    {
        global.cursor = 2;
        escala.atualiza(1.1);
        y = lerp(y, ystart - 20, .1);
        
        if (global.mouse_pressed && !global.transicao)
        {
            //player volta ao normal
            with (obj_player) estado = estado_transicao;
            
            //acao
            if (!reiniciar)
            {
                //voltando pra vila
                with (obj_corda) volta_vila();
            }
            else
            {
                //reiniciando run
                cria_transicao(rm_mina, SPAWN_X_MINA, SPAWN_Y_MINA);
                with (obj_player) reiniciando = true;
            }
            
            
            //efeitos
            toca_som(snd_click, .1);
            escala.squash(.8);
        }
    }
    else
    {
        escala.retorna();
        y = lerp(y, ystart, .1);
    }
}

desenha = function()
{
    selecao();
    
    draw_sprite_ext(sprite_index, image_index, x, y, scale * escala.xscale, scale * escala.yscale, 0, c_white, image_alpha);
    texto_scribble(x, y, texto, 2 * escala.xscale, 2 * escala.yscale, 1, 1,, image_alpha);
}