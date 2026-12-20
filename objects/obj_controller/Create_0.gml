//atualizando o tamanho do display pra full hd
display_set_gui_size(1920, 1080);

//escondendo cursor
window_set_cursor(cr_none);

//salvando o jogo cru para o new game
global.jogo_zerado = json_stringify(guarda_dados());

//carregando o save
load_game();

//variaveis pro pause
pause = false;
fundo = noone;

//variaveis de mouse
global.mouse_hud        = false;
global.mouse_hold       = noone;
global.mouse_pressed    = noone;
global.mouse_released   = noone;
global.cursor           = 0;

//contador de click
global.mouse_clicado    = noone;
atraso_click = 20;
intervalo_click = 6;
timer_click = 0;

//infos da tela de jornada
global.tempo_run = 0;
global.coluna_run = 0;




//função para o click segurado
click_segurado = function()
{
    //avisando q o mouse n esta clicado no começo
    global.mouse_clicado = false;
    
    //primeiro click
    if (global.mouse_pressed)
    {
        //tempo para começar a ter o mouse clicado
        global.mouse_clicado = true;
        timer_click = atraso_click;
    }
    //segurando
    else if (global.mouse_hold)
    {
        timer_click--;
        
        if (timer_click <= 0)
        {
            //colocando o intervalo entre os clicks
            global.mouse_clicado = true;
            timer_click = intervalo_click;
        }
    }
}

//função do pause
alterna_pause = function()
{
    pause = !pause;
    
    //desativando o jogo
    if (pause)
    {
        //tirando foto do fundo
        var _w = surface_get_width(application_surface);
        var _h = surface_get_height(application_surface);
        fundo = sprite_create_from_surface(application_surface, 0, 0, _w, _h, 0, 0, 0, 0);
        
        //desativando todos as instancias
        instance_deactivate_all(true);
        audio_pause_all();
        
        //criando os botoes
        var _x = 60;
        var _y = display_get_gui_height() / 2;
        var _espaco = 150;
        
        instance_create_depth(_x, _y, -9999, obj_btn_menu, {texto: "Retomar", gui: true});
        instance_create_depth(_x, _y + _espaco, -9999, obj_btn_menu, {texto: "Opções", gui: true});
        instance_create_depth(_x, _y + _espaco * 2, -9999, obj_btn_menu, {texto: "Salvar e Sair", gui: true});
    }
    else
    {
        //destruindo os botoes
        with (obj_btn_menu) instance_destroy();
        
        //deletando a foto
        sprite_delete(fundo);
        
        //reativando todas as instancias
        instance_activate_all();
        audio_resume_all();
    }
}

pausando = function()
{
    //ativando o pause com esc
    if (keyboard_check_pressed(vk_escape))
    {
        //n pode pausar
        var _situacoes = room == rm_menu || global.transicao || instance_exists(obj_voltar) || global.jornada_aberta;
        if (!pause && _situacoes) return;   
        
        alterna_pause();
    }
}

desenha_pause = function()
{
    if (!pause) return;
    
    var _w = display_get_gui_width();
    var _h = display_get_gui_height();
    
    //desenhando o fundo
    shader_set(sh_blur);
    draw_sprite_stretched(fundo, 0, 0, 0, _w, _h);
    shader_reset();
    
    //desenhando retangulo preto
    draw_set_alpha(.5);
    draw_set_colour(c_black);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_colour(c_white);
    draw_set_alpha(1);
}

//fonte com outline
font_outline = function()
{
    //setando a fonte com outline
    var _x = 0;
    var _y = 2;
    
    shader_set(sh_meu_outline);
    shader_set_uniform_f(shader_get_uniform(sh_meu_outline, "u_vShadowDelta"), _x, _y);
    shader_reset();
    
    var _grossura = 2;
    var _esq  = _grossura + max(0, -_x);
    var _cima = _grossura + max(0, -_y);
    var _dir  = _grossura + max(0,  _x);
    var _baixo = _grossura + max(0, _y);
    
    scribble_font_bake_shader("fnt_pixel", "fnt_pixel_outline", sh_meu_outline, 2, _esq, _cima, _dir, _baixo, 0, false, 2048, true);
}

font_outline();