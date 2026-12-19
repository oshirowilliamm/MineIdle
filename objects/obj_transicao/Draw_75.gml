for (var i = 0; i <= width; i += espaco) 
{
	for (var j = 0; j <= height; j += espaco) 
    {
        //delay dos losangos de cima esquerda pra baixo direita
        var _atraso = (i + j) / (width + height);
        //progresso de acordo com o atraso
        var _prog = clamp(progresso * 3 - _atraso * 2, 0, 1);
        //tamanho de acordo com o progresso
    	var _tam = espaco * _prog;
        
        //desenhando os losangos
        var _escala = (_tam * 2) / (sprite_get_width(spr_losango) - 5);
        draw_sprite_ext(spr_losango, 0, i, j, _escala, _escala, 0, c_black, 1);
    }
}