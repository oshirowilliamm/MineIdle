//efeitos
escala = new efeito_escala();
hover = false;



troca_modo = function()
{
    //avançando pro prox modo
    if (global.modo_atual < array_length(global.modos) - 1)
    {
        global.modo_atual++;
    }
    else
    {
        global.modo_atual = 0;
    }
    
    //definindo o modo
    global.modo_venda = global.modos[global.modo_atual];
}

selecao = function()
{
    var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);
    
    if (_mouse_sobre)
    {
        global.cursor = 2;
        
        //som de hover
        if (!hover)
        {
            toca_som(snd_hover, .1);
            hover = true;
        }
        
        escala.atualiza(1.3,, .2);
        
        //mudando o modo
        if (global.mouse_pressed) 
        {
            troca_modo();
            
            escala.squash(2, 2);
            
            //som
            toca_som(snd_click, .1);
        }
    }
    else
    {
        escala.retorna(.2);
        hover = false;
    }
}

desenha_texto = function()
{
    var _xscale = escala.xscale;
    var _yscale = escala.yscale;
    var _texto = "";
    
    //definindo o texto de acordo com o modo
    if (global.modo_venda == "MAX")
    {
        _texto = "MAX";
    }
    else
    {
        _texto = string("x{0}", global.modo_venda);
    }
    
    //desenhando o texto
    texto_scribble(x, y, _texto, _xscale, _yscale, 1, 1)
}