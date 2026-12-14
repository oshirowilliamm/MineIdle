draw_set_colour(c_black);

for (var i = 0; i < width; i += espaco) 
{
	for (var j = 0; j < height; j += espaco) 
    {
        var _atraso = (i + j) / (width + height);
        var _prog = clamp(progresso * 2 - _atraso * 2, 0, 1);
    	var _tam = espaco * _prog;
        
        draw_triangle(i, j - _tam, i + _tam, j, i - _tam, j, 0);
        draw_triangle(i, j + _tam, i + _tam, j, i - _tam, j, 0);
    }
}

draw_set_colour(c_white);