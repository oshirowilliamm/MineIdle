persistent = true;
depth = -15000;

//variaveis do tamanho da tela
width = display_get_gui_width();
height = display_get_gui_height();

//variaveis da transicao
estado = noone;
progresso = 0;
espaco = 150;
spd = 1 / (.8 * FPS);



estado_cobrindo = function()
{
    //tempo ate cobrir ate a tela
    progresso = min(progresso + spd, 1);
    
    //cobriu a tela
    if (progresso >= 1)
    {
        //muda de sala
        room_goto(destino);
        
        //vai pra proxima fase
        estado = estado_descobrindo;
    }
}

estado_descobrindo = function()
{
    //diminuindo o tempo
    progresso -= spd;
    
    //ao zerar, acaba a transicao
    if (progresso <= 0)
    {
        global.transicao = false;
        instance_destroy();
    }
}

estado = estado_cobrindo;