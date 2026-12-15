function tutorial(_textos, _sprite)
{
    for (var i = 0; i < array_length(_textos); i++) 
    {
        var _xmargem = 90;
        var _ymargem = 50;
        var _espaco = 70;
        
    	var _x = display_get_gui_width() - _xmargem;
        var _y = display_get_gui_height() - _ymargem - (i * _espaco);
        
        //texto
        texto_scribble(_x, _y, _textos[i], 1.5,, 2, 1, #78809A, .7);
        
        //sprite
        draw_sprite_ext(_sprite[i], 0, _x + 40, _y, 3, 3, 0, c_white, .7);
    }
}