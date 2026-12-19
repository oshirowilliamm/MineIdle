escala = new efeito_escala();
texto = "Voltar";
hover = false;



player_desmaio = function()
{
    if (!instance_exists(obj_player)) return;
    
    //se o player estiver desmaiando, tira a hud
    if (obj_player.estado == obj_player.estado_desmaio)
    {
        return true;
    }
    
    return false;
}

click = function()
{
    with (obj_player) 
    {
        //voando
    	if (estado != estado_voando)
        {
            volta_inicio();
        }
        //cancelando
        else
        {
            path_end();
            estado = estado_parado;
        }
    }
    
    //efeitos
    escala.squash(.8, .8);
    
    //som
    toca_som(snd_click, .1);
}

selecao = function(_x, _y, _xscale, _yscale)
{
    if (mouse_sobre_ui(_x, _y, spr_caixa_vila, _xscale, _yscale))
    {
        global.cursor = 2;
        global.mouse_hud = true;
        
        //efeito
        escala.atualiza(1.1, 1.1);
        
        //som
        if (!hover)
        {
            toca_som(snd_hover, .1);
            hover = true;
        }
        
        //voltando pra vila
        if (global.mouse_pressed)
        {
            click();
        }
    }
    else
    {
        global.mouse_hud = false;
        escala.retorna();
        hover = false;
    }
}

desenha_botao_vila = function()
{
    if (!array_contains(global.rooms_mina, room)) return;
    
    var _x = display_get_gui_width() - 150;
    var _y = display_get_gui_height() - 80;
    var _xscale = global.escala_hud * escala.xscale;
    var _yscale = global.escala_hud * escala.yscale;
    
    texto = obj_player.estado != obj_player.estado_voando ? "Voltar" : "Cancelar"; 
    
    //fundo
    draw_sprite_ext(spr_caixa_vila, 0, _x, _y, _xscale, _yscale, 0, c_white, 1);
    
    //simbolo da vila
    texto_scribble(_x, _y - 8, texto, 2 * escala.xscale, 2 * escala.yscale, 1, 1);
    
    selecao(_x, _y, _xscale, _yscale);
}
