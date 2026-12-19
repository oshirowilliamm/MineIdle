escala = new efeito_escala();
lesma = false;



voltar = function()
{
    //voltar normal
    if (!lesma)
    {
        cria_transicao(rm_vila);
    }
    //voltar da refinação
    else
    {
        if (instance_exists(obj_lesma))
        {
            obj_lesma.sai_refinacao();
        }
        
        instance_destroy();   
    }
}

voltar_click = function()
{
    if (!lesma) return;
    
    //fazendo um retangulo na parte de baixo
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _x1 = 550;
    var _y1 = 750;
    var _x2 = display_get_gui_width();
    var _y2 = display_get_gui_height();
    var _rect = point_in_rectangle(_mx, _my, _x1, _y1, _x2, _y2);
    
    //ao clicar no retangulo, sai
    if (_rect)
    {
        global.cursor = 2;
        
        if (global.mouse_pressed) voltar();
    }
}