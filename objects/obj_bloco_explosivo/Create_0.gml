// Inherit the parent event
event_inherited();

estado = noone;

//variaveis da pulsada
pulsadas = 3;
tempo_pulso = 60;
timer_pulso = tempo_pulso;

//variaveis da explosão
raio_quebra = 1.5;
raio_total = 2.5;



recebe_dano = function(_dano, _critico = false)
{
    if (estado != estado_parado) return;
    
    //efeitos
    toca_som(snd_dano_bloco_explosivo, .1);
    screenshake(2);
    escala.squash(.8);
    aplica_efeito_brilho(c_white);
    
    //mudando o estado
    estado = estado_pulsando;
}

estado_parado = function(){}

estado_pulsando = function()
{
    if (timer_pulso > 0) timer_pulso--;
    
    //dando as pulsadas
    if (timer_pulso <= 0)
    {
        //efeito
        escala.squash(1.5);
        aplica_efeito_brilho(cor_negativo);
        
        //diminuindo as pulsadas
        pulsadas--;
        timer_pulso = tempo_pulso;
    }
    
    //depois da ultima pulsada, explode
    if (pulsadas <= 0)
    {
        estado = estado_explodindo;
    }
}

estado_explodindo = function()
{
    //determinando o alcance da explosão (quantos blocos olhar)
    var _alcance = floor(raio_total);
    var _dano = picareta_dano(false, false) * 5;
    
    //rodando os blocos do lado (5x5)
    for (var i = -_alcance; i <= _alcance; i++)
    {
        for (var j = -_alcance; j <= _alcance; j++)
        {
            //pegando distancia em blocos
            var _dist = sqrt(i * i + j * j);
            
            //fora da explosão
            if (_dist > raio_total) continue
            
            //pegando os blocos do lado
            var _x = x + i * BLOCO_WIDTH;
            var _y = y + j * BLOCO_HEIGHT;
            var _bloco = instance_position(_x, _y, obj_minerio);
            
            //ignorando quem n existe e se o bloco n pode ser quebrado
            if (_bloco == noone || _bloco.dados.picareta > global.nivel_picareta) continue;
            
            //dano do centro
            if (_dist <= raio_quebra)
            {
                _bloco.recebe_dano(_dano, false, false);
            }
            //dano da borda
            else
            {
                _bloco.recebe_dano(_dano / 2, false, false);
            }
        }
    }
    
    //som
    toca_som(snd_bloco_explodindo);
    
    //se destruindo
    marca_quebrado();
    instance_destroy();
}



estado = estado_parado;