//função criadora de minerios
function cria_minerio(_info) constructor
{
    nome            = _info.nome;
    tipo            = _info.tipo;   //pedra, rocha ou cristal
    sprite          = _info.sprite;
    cor             = _info.cor;
    valor           = _info.valor;
    peso            = _info[$ "peso"] ?? 1;
    vida            = _info[$ "vida"] ?? 0;
    tempo_refina    = _info[$ "tempo_refina"] ?? 0;
    tem_upgrade     = _info[$ "tem_upgrade"] ?? true;
    picareta        = _info[$ "picareta"] ?? 0;
    
    //calcula o valor de venda
    static get_valor = function()
    {
        //se n recebe upgrade, retorna o valor base
        if (!tem_upgrade) return valor;
        
        //valor com upgrade
        return valor * (1 + upgrade_valor("valor_minerio") / 100);
    }
}

global.minerios = 
{
    #region Bioma 1
    
    //brutos
    b1_pedra: new cria_minerio(
    {
        nome:           "Pedra",
        tipo:           "pedra",
        sprite:         0,
        cor:            cor_b1_pedra,
        valor:          2,
        peso:           1,
        vida:           50,
        tem_upgrade:    false
    }),
    
    b1_rocha1: new cria_minerio(
    {
        nome:           "Ametilita",
        tipo:           "rocha",
        sprite:         1,
        cor:            cor_b1_rocha1,
        valor:          10,
        peso:           4,
        vida:           100,
        tempo_refina:   3 * FPS
    }),
    
    b1_rocha2: new cria_minerio(
    {
        nome:           "Malacuru",
        tipo:           "rocha",
        sprite:         2,
        cor:            cor_b1_rocha2,
        valor:          30,
        peso:           6,
        vida:           200,
        tempo_refina:   6 * FPS,
        picareta:       1
    }),
    
    b1_cristal: new cria_minerio(
    {
        nome:           "Diarã",
        tipo:           "cristal",
        sprite:         3,
        cor:            cor_b1_cristal,
        valor:          120,
        peso:           10,
        vida:           500,
        tempo_refina:   24 * FPS,
        picareta:       1
    }),
    
    //refinados
    b1_rocha1_refinado: new cria_minerio(
    {
        nome:           "[cor_minerio_refinado]Barra de Ametilita[/]",
        tipo:           "rocha",
        sprite:         0,
        cor:            cor_b1_rocha1,
        valor:          20,
        peso:           4,
        tempo_refina:   6 * FPS
    }),
    
    b1_rocha2_refinado: new cria_minerio(
    {
        nome:           "[cor_minerio_refinado]Barra de Malacuru[/]",
        tipo:           "rocha",
        sprite:         1,
        cor:            cor_b1_rocha2,
        valor:          60,
        peso:           6,
        tempo_refina:   12 * FPS
    }),
    
    b1_cristal_refinado: new cria_minerio(
    {
        nome:           "[cor_minerio_refinado]Jóia Diarã[/]",
        tipo:           "cristal",
        sprite:         2,
        cor:            cor_b1_cristal,
        valor:          240,
        peso:           10,
        tempo_refina:   36 * FPS
    }),
    
    //especiais
    b1_rocha1_especial: new cria_minerio(
    {
        nome:           "[rainbow]Barra de Ametilita[/]",
        tipo:           "rocha",
        sprite:         0,
        cor:            cor_b1_rocha1,
        valor:          80,
        peso:           4
    }),
    
    b1_rocha2_especial: new cria_minerio(
    {
        nome:           "[rainbow]Barra de Malacuru[/]",
        tipo:           "rocha",
        sprite:         1,
        cor:            cor_b1_rocha2,
        valor:          240,
        peso:           6
    }),
    
    b1_cristal_especial: new cria_minerio(
    {
        nome:           "[rainbow]Jóia Diarã[/]",
        tipo:           "cristal",
        sprite:         2,
        cor:            cor_b1_cristal,
        valor:          960,
        peso:           10
    }),
    
    #endregion
}