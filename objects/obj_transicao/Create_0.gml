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

//tocando som
toca_som(snd_transicao_fechando);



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
        
        //tocando som
        toca_som(snd_transicao_abrindo);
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

desenha_transicao = function()
{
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
}

estado = estado_cobrindo;
