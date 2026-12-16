//texto normal
function texto_scribble(_x, _y, _texto, _xscale = 2, _yscale = _xscale, _halign = 0, _valign = 0, _cor = c_white, _alpha = 1, _font = "fnt_pixel_outline", _cor_outline = c_black, _angle = 0)
{
    var _txt = scribble(_texto)
        .starting_format(_font, c_white)
        .outline(_cor_outline)
        .shadow(_cor_outline, 1)
        .align(_halign, _valign)
        .transform(_xscale, _yscale, _angle)
        .blend(_cor, _alpha);
    
    //desenhando    
    _txt.draw(_x, _y);
    
    //retorna colisão
    return _txt.get_bbox(_x, _y);
}

//texto ext
function texto_scribble_ext(_x, _y, _texto, _xscale = 2, _yscale = _xscale, _halign = 0, _valign = 0, _cor = c_white, _alpha = 1, _font = "fnt_pixel_outline", _typist = undefined, _wrap = -1, _cor_outline = c_black)
{
    var _txt = scribble(_texto)
        .starting_format(_font, c_white)
        .outline(_cor_outline)
        .shadow(_cor_outline, 1)
        .align(_halign, _valign)
        .scale(_xscale, _yscale)
        .blend(_cor, _alpha)
    
    //aplicando wrap
    if (_wrap > 0)
    {
        _txt.wrap(_wrap);
    }
    
    //aplicando typist
    if (_typist != undefined)
    {
        _txt.draw(_x, _y, _typist);
    }
    else
    {
        _txt.draw(_x, _y);
    }
}

//formatacao de numero
function formata_numero(_valor)
{
    //sufixos
    static _sufixos = ["", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc"];
    
    var _num = _valor;
    var _sufixo_atual = 0;
    
    //se for grande demais pro sufixo atual
    while (_num >= 999.5 && _sufixo_atual < array_length(_sufixos) - 1) 
    {
        //divide por mil
    	_num /= 1000;
        
        //aumenta o sufixo
        _sufixo_atual++;
    }
    
    //menor que mil, so arredonda
    if (_sufixo_atual == 0) return string(round(_num));
    
    //abaixo de 10, mostra uma casa decimal
    var _casas = (_num < 9.95) ? 1 : 0;
    var _str = string_format(_num, 0, _casas);
    
    //tirando o numero depois do . apos a dezena
    _str = string_replace(_str, ".0", "");  
    
    //retornado o numero com o sufixo
    return _str + _sufixos[_sufixo_atual];  
}