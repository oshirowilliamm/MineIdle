depth = -y;

//efeitos
escala = new efeito_escala();
inicia_efeito_brilho();

//se o gerador n passou o tipo_bloco, coloca o padrão como a pedra 1
if (!variable_instance_exists(id, "tipo_bloco")) tipo_bloco = "b1_pedra";

//dados do bloco
dados = global.minerios[$ tipo_bloco];
image_index = dados.sprite;

//vida
vida = dados.vida;
max_vida = dados.vida;

//tempo pra regeneração
tempo_regen = 7 * FPS;
timer_regen = tempo_regen;

//brilhinho
brilho_timer    = irandom_range(1 * FPS, 6 * FPS);
brilho_frame    = -1;
brilho_sprite   = spr_brilhinho1;

//dano em area
dano_atraso = 0;
timer_atraso = 0;




//destroi o bloco que esta fora da camera
descarrega_bloco = function()
{
    //informações da camera
    var _vx = camera_get_view_x(view_camera[0]);
    var _vy = camera_get_view_y(view_camera[0]);
    var _vw = camera_get_view_width(view_camera[0]);
    var _vh = camera_get_view_height(view_camera[0]);
    
    //margens
    var _margem_x = (MARGEM + 1) * BLOCO_WIDTH;
    var _margem_y = (MARGEM + 1) * BLOCO_HEIGHT;
    
    //pegando inicio e fim da camera
    var _xinicio = _vx - _margem_x;
    var _xfim    = _vx + _vw + _margem_x;
    var _yinicio = _vy - _margem_y;
    var _yfim    = _vy + _vh + _margem_y;
    
    //se ficar fora da camera, se destroi
    if ((x < _xinicio || x > _xfim) || (y < _yinicio || y > _yfim))
    {
        instance_destroy();
    }
}

//recebendo dano
som_bloco = function(_som)
{
    if (!_som) return;
    
    //som da pedra
    if (dados.tipo == "pedra")
    {
        toca_som(snd_dano, .1);
    }
    //som do cristal
    else if (dados.tipo == "cristal")
    {
        var _sons = choose(snd_dano_cristal0, snd_dano_cristal1, snd_dano_cristal2, snd_dano_cristal3, snd_dano_cristal4);
        toca_som(_sons, .1);
    }
    //som minerio
    else
    {
        var _sons = choose(snd_dano_minerio0, snd_dano_minerio1, snd_dano_minerio2, snd_dano_minerio3, snd_dano_minerio4);
        toca_som(_sons, .1);
    }
}

atualiza_dano_atraso = function()
{
    if (timer_atraso <= 0) return;
    
    timer_atraso--;
    
    if (timer_atraso <= 0)
    {
        recebe_dano(dano_atraso, false, false);
        dano_atraso = 0;
    }
}

aplica_impacto = function(_dano, _picareta)
{
    if (!_picareta) return
    
    //se n teve chance, n faz nada
    if (upgrade_valor("impacto") <= 0) return;
    if (random(100) >= upgrade_valor("impacto_chance")) return;
    
    var _raio = 1;
    var _alcance = floor(_raio);
    
    //rodando os blocos do lado (5x5)
    for (var i = -_alcance; i <= _alcance; i++)
    {
        for (var j = -_alcance; j <= _alcance; j++)
        {
            //tirando o proprio bloco
            if (j == 0 && i == 0) continue;
            
            //pegando distancia em blocos
            var _dist = sqrt(i * i + j * j);
            
            //fora da explosão
            if (_dist > _raio) continue
            
            //pegando os blocos do lado
            var _x = x + i * BLOCO_WIDTH;
            var _y = y + j * BLOCO_HEIGHT;
            var _bloco = instance_position(_x, _y, obj_minerio);
            
            //ignorando quem n existe e se o bloco n pode ser quebrado
            if (_bloco == noone || _bloco.dados.picareta > global.nivel_picareta) continue;
            
            //aplicando dano
            var _damage = _dano * (upgrade_valor("impacto_dano") / 100);
            _bloco.dano_atraso += _damage;
            _bloco.timer_atraso = ceil(_dist * 4);
        }
    }
}

recebe_dano = function(_dano, _critico = false, _som = true, _picareta = false)
{
    //golpe sem dano
    if (_dano <= 0)
    {
        //som
        if (_som)
        {
            var _sons = choose(snd_picareta_errada0, snd_picareta_errada1, snd_picareta_errada2, snd_picareta_errada3, snd_picareta_errada4);
            toca_som(_sons, .1);
        }
        
        //efeitos
        screenshake(1);
        escala.squash(.8);
        return;
    }
    
    //ja ta quebrado
    if (vida <= 0) return;
    
    //tirando vida
    vida -= _dano;
    aplica_impacto(_dano, _picareta);
    
    //tempo de regeneração
    timer_regen = tempo_regen;
    
    //se quebrou, sai da função
    if (vida <= 0) return;
    
    //efeitos
    som_bloco(_som);
    screenshake(1);
    escala.squash(.8);
    aplica_efeito_brilho(_critico ? cor_negativo : c_white);
}

//morrendo
cria_drop = function()
{
    var _qtd = 1;
    
    //chance de drop duplo
    if (random(100) < upgrade_valor("drop_duplo"))
    {
        _qtd = 2;
        
        toca_som(snd_drop_duplo, .2);
    }
    
    //chance de drop triplo
    if (random(100) < upgrade_valor("drop_triplo"))
    {
        _qtd = 3;
        
        toca_som(snd_drop_duplo, .2);
    }
    
    //se for cristal
    if (dados.tipo == "cristal")
    {
        _qtd++;
    }
    
    //infos pra mandar pro drop
    var _infos = {index: dados.sprite, tipo: tipo_bloco};
    
    //criando o drop
    repeat (_qtd) 
    {
    	instance_create_layer(x, y, "Drops", obj_drop, _infos);
    }
    
    //criando drop de moeda
    if (random(100) < upgrade_valor("minerio_moeda"))
    {
        var _drop = instance_create_layer(x, y, "Drops", obj_drop, _infos);
        _drop.moeda = true;
        _drop.sprite_index = spr_moeda;
        _drop.image_index = 0;
    }
}

marca_quebrado = function()
{
    //marcando o bloco como quebrado na struct
    var _col   = floor((x - X_INICIAL) / BLOCO_WIDTH);
    var _linha = floor((y - Y_INICIAL) / BLOCO_HEIGHT);
    
    global.blocos_struct[_col][_linha] = "vazio";
}

morre = function()
{
    if (vida <= 0)
    {
        marca_quebrado();
        
        //efeitos
        toca_som(snd_bloco_destruindo, .1);
        screenshake(3);
        
        //dropando item
        cria_drop();
        
        //se destruindo
        instance_destroy();
    }
}

//regenera vida
regenera_vida = function()
{
    //se a vida estiver cheia, n faz nada
    if (vida >= max_vida) return;
    
    //abaixando o timer
    if (timer_regen > 0) timer_regen--;
    
    //quando o tempo terminar, regenera a vida
    if (timer_regen <= 0)
    {
        vida = max_vida;
        timer_regen = tempo_regen;
    }
}

//desenho dos efeitos
desenha_rachaduras = function()
{
    //se a vida tiver cheia, n faz nada
    if (vida >= max_vida) return false;
    
    //dividindo a vida em 5 estagios
    var _vida = floor((max_vida - vida) * 5 / max_vida);
    
    //o index muda de acordo com a vida, com o valor de no maximo 4 por causa da rachadura
    var _index = min(4, _vida);
    
    //desenhando as rachaduras
    draw_sprite_ext(spr_rachaduras, _index, x, y, escala.xscale, escala.yscale, 0, c_white, 1);
}

atualiza_brilho = function()
{
    //pedra n brilha
    if (dados.tipo == "pedra") return;
    
    //timer do brilho
    if (brilho_frame < 0)
    {
        brilho_timer--;
        
        //ao zerar o timer, escolhe o brilho e coloca o frame
        if (brilho_timer <= 0)
        {
            brilho_frame = 0;
            brilho_sprite = choose(spr_brilhinho1, spr_brilhinho2);
        }
    }
    //brilhando
    else
    {
        brilho_frame += 8 / FPS;
        
        //terminou a animação, proximo timer
        if (brilho_frame >= sprite_get_number(brilho_sprite))
        {
            brilho_frame = -1;
            brilho_timer = irandom_range(1 * FPS, 6 * FPS);
        }
    }
}

desenha_brilho = function()
{
    //brilhinho
    if (brilho_frame > 0)
    {
        draw_sprite(brilho_sprite, brilho_frame, x, y);
    }
}
