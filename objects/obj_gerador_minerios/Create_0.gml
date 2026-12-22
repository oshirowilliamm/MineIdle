//posição inicial da primeira colunas
#macro X_INICIAL 336
#macro Y_INICIAL 111

//colunas e linhas
#macro MAX_COLUNAS 50 
#macro MAX_LINHAS 25

//margem de visualização dos blocos
#macro MARGEM 2 

//tamanho do bloco
#macro BLOCO_WIDTH  32
#macro BLOCO_HEIGHT 32

//porcentagem de uma pedra virar um minerio
#macro CHANCE_VEIA 15

//contando a run
global.dados.run_atual++;

//inicializando o a struct dos blocos
global.blocos_struct = array_create(MAX_COLUNAS);
for (var i = 0; i < MAX_COLUNAS; i++)
{
    global.blocos_struct[i] = array_create(MAX_LINHAS, undefined);
}

//variaveis para atualizar os blocos
coluna_inicio   = -1;
coluna_fim      = -1;
linha_inicio    = -1;
linha_fim       = -1;





//pegando as chances de cada minerio/cristal
pega_chances = function(_minerio, _col = MAX_COLUNAS)
{
    var _upgrade_minerio = 1 + upgrade_valor("mais_minerios") / 100;
    var _upgrade_cristal = 1 + upgrade_valor("mais_cristais") / 100;
    
    //chances dos minerios e cristal
    var _chances =
    {
        rocha1: _minerio.rocha1.chance * _upgrade_minerio,
        rocha2: _minerio.rocha2.chance * _upgrade_minerio,
        rocha3: _minerio.rocha3.chance * _upgrade_minerio,
        cristal: _minerio.cristal.chance * _upgrade_cristal,
        explosivo: .5
    }
    
    //bloco explosivo so aparece dps
    if (global.dados.run_atual <= 5) _chances.explosivo = 0;
    
    //disposição dos minerios
    if (_col < MAX_COLUNAS / 4.6) _chances.rocha2 = 0;
    if (_col < MAX_COLUNAS / 2.4) _chances.rocha3 = 0;
    
    //cristal so dps do upgrade
    if (!upgrade_valor("desbloqueia_cristal")) _chances.cristal = 0;
    
    return _chances;
}

//verifica se tem minerio (rocha) do lado
tem_minerio = function(_col, _linha)
{
    //fora da mina
    if (_col < 0 || _linha < 0) return false;
    
    //bloco invalido
    var _tipo = global.blocos_struct[_col][_linha];
    if (_tipo == undefined || _tipo == "vazio" || _tipo == "explosivo") return false;
    
    //retornando se for rocha
    return global.minerios[$ _tipo].tipo == "rocha";
}

//faz os blocos do lado virar veia
minerios_veias = function(_col, _linha)
{
    var _chance_veia = random(100) < CHANCE_VEIA;
    
    //esquerda
    if (tem_minerio(_col - 1, _linha) && _chance_veia)
    {
        return global.blocos_struct[_col - 1][_linha];
    }
    
    //cima
    if (tem_minerio(_col, _linha - 1) && _chance_veia)
    {
        return global.blocos_struct[_col][_linha - 1];
    }
    
    //se n encontrou nada
    return undefined;
}

//sorteando o tipo do bloco
sorteia_bloco = function(_col, _linha)
{
    var _bioma_atual = global.biomas[$ room_get_name(room)];
    var _minerios = _bioma_atual.minerios;
    var _chances = pega_chances(_minerios, _col);
    
    //sorteando um numero
    var _sorteio = random(100);
    
    //paredão no final do bioma
    if (_col >= MAX_COLUNAS - 2) return "b2_pedra";
    if (_col == MAX_COLUNAS - 3) 
    {
        if (random(100) < 70) return "b2_pedra";
    }
    if (_col == MAX_COLUNAS - 4) 
    {
        if (random(100) < 50) return "b2_pedra";
    }
    if (_col == MAX_COLUNAS - 5) 
    {
        if (random(100) < 30) return "b2_pedra";
    }
    
    //cristal
    var _limite = _chances.cristal;
    if (_sorteio < _limite) return _minerios.cristal.nome;
    
    //rocha3
    _limite += _chances.rocha3;
    if (_sorteio < _limite) return _minerios.rocha3.nome;
    
    //rocha2
    _limite += _chances.rocha2;
    if (_sorteio < _limite) return _minerios.rocha2.nome;
    
    //rocha1
    _limite += _chances.rocha1;
    if (_sorteio < _limite) return _minerios.rocha1.nome;
    
    //se for bloco explosivo
    _limite += _chances.explosivo;
    if (_sorteio < _limite) return "explosivo";
    
    //se for veia
    var _veia = minerios_veias(_col, _linha);
    if (_veia != undefined) return _veia;
    
    //pedra
    return _minerios.pedra.nome;
}

//criando o bloco
cria_bloco = function(_col, _linha)
{
    //posição dos blocos
    var _x = X_INICIAL + (_col * BLOCO_WIDTH);
    var _y = Y_INICIAL + (_linha * BLOCO_HEIGHT);
    
    //se o bloco ja existe na room, retorna
    if (position_meeting(_x, _y, obj_minerio)) return;
    
    //sorteando o bloco
    if (global.blocos_struct[_col, _linha] == undefined)
    {
        global.blocos_struct[_col, _linha] = sorteia_bloco(_col, _linha);
    }
    
    //se foi quebrado, retorna
    var _tipo = global.blocos_struct[_col, _linha];
    if (_tipo == "vazio") return;
    
    //criando bloco explosivo
    if (_tipo == "explosivo")
    {
        instance_create_layer(_x, _y, layer, obj_bloco_explosivo);
    }
    //criando bloco normal
    else
    {
        instance_create_layer(_x, _y, layer, obj_minerio, {tipo_bloco: _tipo});
    }
}

//criando os blocos apenas perto da camera
atualiza_blocos_visiveis = function()
{
    //infos da camera
    var _vx = camera_get_view_x(view_camera[0]);
    var _vy = camera_get_view_y(view_camera[0]);
    var _vw = camera_get_view_width(view_camera[0]);
    var _vh = camera_get_view_height(view_camera[0]);
    
    //colunas e linhas inicial e final
    var _col_inicio = floor((_vx - X_INICIAL) / BLOCO_WIDTH) - MARGEM;
    var _col_fim    = ceil((_vx + _vw - X_INICIAL) / BLOCO_WIDTH) + MARGEM;
    var _row_inicio = floor((_vy - Y_INICIAL) / BLOCO_HEIGHT) - MARGEM;
    var _row_fim    = ceil((_vy + _vh - Y_INICIAL) / BLOCO_HEIGHT) + MARGEM;
    
    //travando as colunas
    _col_inicio = max(0, _col_inicio);
    _col_fim    = min(MAX_COLUNAS - 1, _col_fim);
    _row_inicio = max(0, _row_inicio);
    _row_fim    = min(MAX_LINHAS - 1, _row_fim);
    
    //se n mudou nada, nao faz nada
    if (coluna_inicio == _col_inicio && coluna_fim == _col_fim && 
        linha_inicio == _row_inicio && linha_fim == _row_fim) return;
    
    //guardando as colunas e linhas atuais
    coluna_inicio   = _col_inicio;
    coluna_fim      = _col_fim;
    linha_inicio    = _row_inicio;
    linha_fim       = _row_fim;
    
    //gerando os blocos
    for (var i = coluna_inicio; i <= coluna_fim; i++)
    {
        for (var j = linha_inicio; j <= linha_fim; j++)
        {
            cria_bloco(i, j);
        }
    }
}





//debug
desenha_numero_struct = function()
{
    var _vx = camera_get_view_x(view_camera[0]);
    var _vw = camera_get_view_width(view_camera[0]);
    
    var _inicio = max(0, floor((_vx - X_INICIAL) / BLOCO_WIDTH) - MARGEM);
    var _fim    = min(MAX_COLUNAS - 1, ceil((_vx + _vw - X_INICIAL) / BLOCO_WIDTH) + MARGEM);
    
    for (var i = _inicio; i <= _fim; i++)
    {
        for (var j = 0; j < MAX_LINHAS; j++)
        {
            var _x = X_INICIAL + (i * BLOCO_WIDTH);
            var _y = Y_INICIAL + (j * BLOCO_HEIGHT);
            
            draw_text_transformed(_x, _y, string(global.blocos_struct[i][j]), .5, .5, 0);
        }
    }
}