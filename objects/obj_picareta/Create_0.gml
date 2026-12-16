//começa invisivel
visible = false;

//vendo quem é o dono
dono = noone;

//cooldown da picareta
cooldown_atual = 0;

//controles para o bloco e o seletor
bloco = noone;
alvos = [];

//variaveis do seletor
seletor = noone;
x_sel = 0;
y_sel = 0;
xscale_sel = 0;
yscale_sel = 0;




//metodos visuais
segue_player = function()
{
    if (instance_exists(dono))
    {
        x = dono.x;
        y = dono.yy;
        
        //fica na frente do player
        depth = dono.depth - 1;
    }
}

define_sprite = function()
{
    if (instance_exists(dono))
    {
        if (visible)
        {
            //espelhando igual o dono
            image_xscale = dono.dir;
            
            //mudando a sprite de acordo com a direção
            switch (dono.direcao)
            {
                //direita
                case 0:
                    sprite_index = spr_picareta_side;
                    x = dono.x - 10;
                    y = dono.yy - 6;
                break;
                
                //cima
                case 1:
                    sprite_index = spr_picareta_back;
                    x = dono.x + 3;
                    y = dono.yy - 11;
                break;
                
                //esquerda
                case 2: 
                    sprite_index = spr_picareta_side;
                    x = dono.x + 10;
                    y = dono.yy - 6;
                break;
                
                //baixo
                case 3:
                    sprite_index = spr_picareta_front;
                    x = dono.x + 1;
                    y = dono.yy - 18;
                break;
            }
        }
    }
}

//pegando os blocos que vou minerar
adiciona_alvo = function(_x, _y)
{
    var _bloco = instance_position(_x, _y, obj_minerio);
    
    if (_bloco != noone)
    {
        //colocando o bloco da lista de alvos
        array_push(alvos, _bloco);
    }   
}

primeiro_bloco = function(_pos, _inicial, _quantidade)
{
    //calculo do centro do primeiro bloco de um grupo, com a mira no centro
    var _mira = (_pos - _inicial) / BLOCO_WIDTH + .5;
    var _casa = round(_mira - _quantidade / 2); 
    
    return _inicial + _casa * BLOCO_WIDTH;
}

define_alvos = function(_x, _y, _dir)
{   
    var _dx = lengthdir_x(1, _dir);
    var _dy = lengthdir_y(1, _dir);
    
    var _colunas, _linhas, _x1, _y1;
    
    //mirando para os lados
    if (abs(_dx) > abs(_dy))
    {
        _colunas = global.picareta.profundidade;
        _linhas  = global.picareta.largura;
        
        //esquerda
        if (_dx < 0)
        {
            _x1 = bloco.x - (_colunas - 1) * BLOCO_WIDTH;
        }
        //direita
        else
        {
            _x1 = bloco.x;
        }
        
        _y1 = primeiro_bloco(_y, Y_INICIAL, _linhas);
    }
    //mirando para cima ou baixo
    else
    {
        _colunas = global.picareta.largura;
        _linhas  = global.picareta.profundidade;
        
        _x1 = primeiro_bloco(_x, X_INICIAL, _colunas);
        
        //cima
        if (_dy < 0) 
        {
            _y1 = bloco.y - (_linhas - 1) * BLOCO_HEIGHT;
        }
        //baixo
        else
        {
            _y1 = bloco.y;
        }
    }
    
    //pegando os blocos do retângulo
    for (var i = 0; i < _colunas; i++)
    {
        for (var j = 0; j < _linhas; j++)
        {
            adiciona_alvo(_x1 + i * BLOCO_WIDTH, _y1 + j * BLOCO_HEIGHT);
        }
    }
    
    //seletor cobrindo o retângulo
    xscale_sel = (_colunas - 1) * BLOCO_WIDTH;
    yscale_sel = (_linhas - 1) * BLOCO_HEIGHT;
    x_sel = _x1 + xscale_sel / 2;
    y_sel = _y1 + yscale_sel / 2;
}

linha_mineracao = function()
{
    bloco = noone;
    alvos = [];
    
    //pegando a distancia da linha
    var _dir = point_direction(dono.x, dono.yy, mouse_x, mouse_y);
    var _dist = 30; 
    
    //pegando a posição da linha
    for (var i = 0; i <= _dist; i += 2)
    {
        var _x = dono.x + lengthdir_x(i, _dir);
        var _y = dono.yy + lengthdir_y(i, _dir);
        
        //vendo se tem um bloco na minha visão
        var _bloco = instance_position(_x, _y, obj_minerio);
        
        //salvando o bloco que esta na minha visão
        if (_bloco != noone)
        {
            bloco = _bloco;
            define_alvos(_x, _y, _dir);
            break;
        }
    }
    
    //guardando onde a linha parou para o debug
    linha_x = _x;
    linha_y = _y;
}

//metodos de iniciação e encerramento do golpe
inicia_golpe = function()
{
    visible = true;
}

encerra_golpe = function()
{
    visible = false;
}

//efeito
efeito_numero = function(_bloco, _dano, _critico)
{
    var _variaveis = {};
    
    //modificando o texto
    if (!_critico)
    {
        _variaveis = 
        {
            texto: string("{0}", _dano),
            cor: c_white,
            scale_inicial: 1
        }
    }
    else
    {
        _variaveis = 
        {
            texto: string("[shake]{0}![/]", _dano),
            cor: cor_negativo,
            scale_inicial: 1.5
        }
        
        toca_som(snd_critico, .1);
    }
    
    //criando o numero
    var _random = choose(-3, -2, 2, 3);
    var _x = _bloco.x + _random;
    var _y = _bloco.y - 10 + _random;
    
    instance_create_depth(_x, _y, -9999, obj_efx_numero_dano, _variaveis);
}

//upgrade
critico = function()
{
    //se aconteceu o critico, retorna true ou false
    return random(100) < upgrade_valor("chance_critico");
    //return random(100) < 100;
}

stamina_critico = function(_critico)
{
    if (_critico)
    {
        //calculando porcentagem do critico_stamina
        if (random(100) < upgrade_valor("critico_stamina"))
        {
            //chamando o metodo da stamina
            obj_hud_stamina.recupera_stamina();
        }
    }
}

//metodos de mineração
calcula_dano = function(_critico)
{
    //calculando o dano
    var _upgrade = 1 + upgrade_valor("dano_picareta") / 100;
    var _dano = global.picareta.dano * _upgrade;
    
    //se tiver critico, recalcula o dano
    if (_critico)
    {
        _dano *= 2;
    }
    
    return ceil(_dano);
}

golpeia_bloco = function(_bloco)
{
    if (!instance_exists(_bloco)) return;
    
    //se tem a picareta necessária pra quebrar
    if (global.nivel_picareta >= _bloco.dados.picareta)
    {
        //pegando o dano e o critico
        var _critico = critico();
        var _dano = calcula_dano(_critico);
        
        //aplicando dano
        _bloco.recebe_dano(_dano, _critico);
        
        //critico stamina
        stamina_critico(_critico);
        
        //efeito de numero (n tem no bloco explosivo)
        if (!_bloco.explosivo)
        {
            efeito_numero(_bloco, formata_numero(_dano), _critico);
        }
    }
    //se n tem
    else
    {
        //da 0 de dano
        _bloco.recebe_dano(0, false);
        
        //efeito do aviso
        var _x = obj_player.x;
        var _y = obj_player.yy - 20;
        var _struct = {texto: "Preciso de uma picareta melhor!"};
        
        if (!instance_exists(obj_efx_mensagem))
        {
            instance_create_depth(_x, _y, -9999, obj_efx_mensagem, _struct);
        }
    }
}

aplica_golpe = function()
{
    //rodando a lista de blocos
    for (var i = 0; i < array_length(alvos); i++) 
    {
        //aplicando o golpe em cada bloco da lista
    	golpeia_bloco(alvos[i]);
    }
    
    //ativando cooldown
    cooldown_atual = global.picareta.cooldown;
}   

//metodos de selecao    
meu_seletor = function()
{
    //se existe o bloco
    if (instance_exists(bloco))
    {
        //criando o seletor
        if (!instance_exists(seletor))
        {
            seletor = instance_create_depth(bloco.x, bloco.y, obj_player.depth + 1, obj_seletor);
        }
        
        //atualizando a posição do seletor
        seletor.x = x_sel;
        seletor.y = y_sel;
        seletor.image_xscale = 1 + xscale_sel / sprite_get_width(spr_seletor);
        seletor.image_yscale = 1 + yscale_sel / sprite_get_height(spr_seletor);
        
        //destroi se o bloco explosivo esta explodindo
        if (bloco.explosivo)
        {
            if (bloco.estado != bloco.estado_parado) instance_destroy(seletor);
        }
    }
    //se n tem bloco na minha visao
    else
    {
        //destruindo o seletor
        if (instance_exists(seletor))
        {
            instance_destroy(seletor);
        }
    }
}