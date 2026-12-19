depth = -999;

cam = view_camera[0];
sombra_surface = surface_create(camera_get_view_width(cam), camera_get_view_height(cam));





luz_player = function(_cam_x, _cam_y)
{
    if (!instance_exists(obj_player)) return;
    
    with (obj_player) 
    {
    	//pegando posição do player
        var _x = x - _cam_x;
        var _y = yy - _cam_y;
        
        var _flick = random_range(-0.01, 0.01);
        
        //dados da iluminação
        var _alcance = .3 * (1 + upgrade_valor("alcance_lanterna") / 100);
        var _brilho = 1 + _flick;
        var _escala = _alcance + _flick;
        
        //se tiver na vila, o alcance fica grandão
        if (room == rm_vila)
        {
            _escala = 4;
            _brilho = .9;
        }
        
        //desenhando a luz
        draw_sprite_ext(spr_circulo_luz, 0, _x, _y, _escala, _escala, 0, cor_luz, _brilho);
    }
}

brilho_minerio = function()
{
    if (!instance_exists(obj_minerio)) return;
    
    with (obj_minerio) 
    {
        //tirando a pedra
        if (dados.tipo != "pedra")
        {
            //brilho do minerio
            draw_sprite_ext(spr_blocos_halo, image_index, x, y, xscale, yscale, 0, dados.cor, .8);
            draw_sprite_ext(spr_blocos_brilho, image_index, x, y, xscale, yscale, 0, c_white, .4);
        }
    }
}

luz_ponto = function(_cam_x, _cam_y)
{
    if (!instance_exists(obj_ilumina_ponto)) return
    
    with (obj_ilumina_ponto) 
    {
        //posição
        var _x = x - _cam_x;
        var _y = y - _cam_y;
        
    	//desenhando a luz
        draw_sprite_ext(spr_circulo_luz, 0, _x, _y, alcance, alcance, 0, cor_luz, brilho);
    }
}

luz_poste = function(_cam_x, _cam_y, alpha = 1)
{
    if (!instance_exists(obj_ilumina_poste)) return
    
    with (obj_ilumina_poste) 
    {
        //posição
        var _x = x - _cam_x;
        var _y = y - _cam_y;
        
    	var _flick = random_range(-0.02, 0.02);
        var _escala = .8 + _flick;
        var _brilho = (1 + (_flick * 2)) * alpha;
        
        //desenhando a luz
        draw_sprite_ext(spr_circulo_luz, 0, _x, _y, _escala, _escala, 0, cor_poste, _brilho);
    }
}

luz_drop = function(_cam_x, _cam_y)
{
    if (!instance_exists(obj_drop)) return
    
    with (obj_drop) 
    {
        if (!brilha) continue;
        
        //posição
        var _x = x - _cam_x;
        var _y = y - _cam_y;
        
    	var _flick = random_range(-0.02, 0.02);
        var _escala = .8 + _flick;
        var _brilho = .7;
        
        //desenhando a luz
        draw_sprite_ext(spr_luz_drop, 0, _x, _y + z, _escala, _escala, 0, cor_luz, _brilho);
    }
}

luz_corda = function(_cam_x, _cam_y)
{
    if (!instance_exists(obj_corda_cima) || !instance_exists(obj_corda_baixo)) return
    
    var _onda = (sin(3 * current_time / 1000) + 1) / 2 * .05;
    var _brilho = 1;
    
    with (obj_corda_cima) 
    {
        //posição
        var _x = x - _cam_x - 10;
        var _y = y - _cam_y + 10;
        
        var _escala = 1 + _onda;
        
        //desenhando a luz
        draw_sprite_ext(spr_circulo_luz_corda, 0, _x, _y, _escala, _escala, 0, cor_corda, _brilho);
    }
    
    with (obj_corda_baixo) 
    {
        //posição
        var _x = x - _cam_x + 5;
        var _y = y - _cam_y;
        
        var _xscale = 1.8 + _onda;
        var _yscale = 1.3 + _onda;
        
        //desenhando a luz
        draw_sprite_ext(spr_circulo_luz_corda2, 0, _x, _y, _xscale, _yscale, 0, cor_corda, _brilho);
    }
}

luz_tocha = function(_cam_x, _cam_y)
{
    if (!instance_exists(obj_tocha)) return
    
    with (obj_tocha) 
    {
        //posição
        var _x = x - _cam_x;
        var _y = y - _cam_y;
        
    	var _flick = random_range(-0.02, 0.02);
        var _escala = 1.5 + _flick;
        var _brilho = 1;
        
        //desenhando a luz
        draw_sprite_ext(spr_circulo_luz_tocha, 0, _x, _y, _escala, _escala, 0, cor_luz, _brilho);
    }
}

//escuridão (sombra)
desenha_escuridao = function()
{
    var _cam_x = camera_get_view_x(cam);
    var _cam_y = camera_get_view_y(cam);
    var _cam_w = camera_get_view_width(cam);
    var _cam_h = camera_get_view_height(cam);
    
    if (surface_exists(sombra_surface))
    {
        //desenhando na surface
        surface_set_target(sombra_surface);
        
        //desenhando a escuridao
        draw_clear(c_black);
        
        //iluminação
        gpu_set_blendmode(bm_add);
        
        luz_player(_cam_x, _cam_y);
        luz_ponto(_cam_x, _cam_y);
        luz_drop(_cam_x, _cam_y);
        luz_corda(_cam_x, _cam_y);
        luz_tocha(_cam_x, _cam_y);
        
        gpu_set_blendmode(bm_normal);
        luz_poste(_cam_x, _cam_y);
        
        surface_reset_target();
    }
    //cria a surface se n foi criada
    else
    {
        sombra_surface = surface_create(_cam_w, _cam_h);
    }
    
    //desenhando o brilho abaixo da surface
    gpu_set_blendmode(bm_add);
    
    brilho_minerio();
    
    gpu_set_blendmode(bm_normal);
    
    //picareta por cima do halo
    with (obj_picareta) event_perform(ev_draw, 0);
    
    //aplicando a surface
    gpu_set_blendmode_ext(bm_dest_colour, bm_zero);
    draw_surface(sombra_surface, _cam_x, _cam_y);
    
    //desenhando o brilho acima da surface
    gpu_set_blendmode(bm_add);
    
    luz_poste(0, 0, .2);
    
    gpu_set_blendmode(bm_normal);
}