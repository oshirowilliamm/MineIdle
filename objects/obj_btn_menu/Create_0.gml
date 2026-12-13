escala = new efeito_escala();

cor = c_gray;

//efeito do hover
deslocamento = 0;
estava_sobre = false;



selecao = function()
{
    switch (texto)
    {
        case "Continuar":
            cria_transicao(rm_vila, "tela");
        break;
        
        case "Novo Jogo":
            new_game();
            cria_transicao(rm_vila, "tela");
        break;
        
        case "Sair":
            game_end();
        break;
    }
}

desenha_menu = function()
{
    //texto
    var _txt = estava_sobre ? "[rainbow]" + texto + "[/]" : texto;
    var _box = texto_scribble(x + deslocamento, y, _txt, escala.xscale, escala.yscale, 0, 1, cor);
    
    var _mouse_sobre = point_in_rectangle(mouse_x, mouse_y, _box.left - deslocamento, _box.top, _box.right, _box.bottom);
    
    if (_mouse_sobre)
    {
        //desloca pra direita
        deslocamento = lerp(deslocamento, 10, .1);
        
        //muda a cor
        cor = merge_colour(cor, c_white, .1);
        
        //efeito de pop
        if (!estava_sobre)
        {
            escala.squash(1.2);
            estava_sobre = true;
        }
        
        escala.retorna();
        
        //clicou
        if (global.mouse_pressed)
        {
            selecao();
        }
    }
    else
    {
        estava_sobre = false;
        deslocamento = lerp(deslocamento, 0, .1);
        cor = merge_colour(cor, c_gray, .1);
    }
}
