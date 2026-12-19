escala = new efeito_escala();

//tamanho de acordo com a gui
tam = gui ? 3 : 1;

//cor
cor = c_gray;

//efeito do hover
deslocamento = 0;
estava_sobre = false;


selecao = function()
{
    switch (texto)
    {
        //menu
        case "Continuar":
            cria_transicao(rm_vila);
        break;
        
        case "Novo Jogo":
            new_game();
            cria_transicao(rm_mina);
        break;
        
        case "Opções":
            
        break;
        
        case "Sair":
            game_end();
        break;
        
        //pause
        case "Retomar":
            obj_controller.alterna_pause();
        break;
        
        case "Salvar e Sair":
            obj_controller.alterna_pause();
            save_game();
            cria_transicao(rm_menu);
        break;
    }
}

desenha_menu = function(_mx = mouse_x, _my = mouse_y)
{
    //texto
    var _txt = estava_sobre ? "[rainbow]" + texto + "[/]" : texto;
    var _desloc = deslocamento * tam;
    var _box = texto_scribble(x + _desloc, y, _txt, escala.xscale * tam, escala.yscale * tam, 0, 1, cor);
    
    var _mouse_sobre = point_in_rectangle(_mx, _my, _box.left - _desloc, _box.top, _box.right, _box.bottom);
    
    if (_mouse_sobre)
    {
        global.cursor = 2;
        escala.retorna();
        
        //desloca pra direita
        deslocamento = lerp(deslocamento, 10, .1);
        
        //muda a cor
        cor = merge_colour(cor, c_white, .1);
        
        //efeito de pop
        if (!estava_sobre)
        {
            escala.squash(1.2);
            toca_som(snd_hover, .1);
            estava_sobre = true;
        }
        
        //clicou
        if (global.mouse_pressed)
        {
            selecao();
            toca_som(snd_click, .1);
            escala.squash(.8);
        }
    }
    else
    {
        //retornando os efeitos
        estava_sobre = false;
        escala.retorna();
        deslocamento = lerp(deslocamento, 0, .1);
        cor = merge_colour(cor, c_gray, .1);
    }
}
