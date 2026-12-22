//função criadora de minerios
function cria_minerio(_info) constructor
{
    nome            = _info.nome;
    tipo            = _info.tipo;   //pedra, rocha ou cristal
    sprite          = _info.sprite;
    cor             = _info.cor;
    valor           = _info[$ "valor"] ?? 0;
    peso            = _info[$ "peso"] ?? 1;
    vida            = _info[$ "vida"] ?? 0;
    tempo_refina    = _info[$ "tempo_refina"] ?? 0;
    picareta        = _info[$ "picareta"] ?? 0;
    eh_pedra        = _info[$ "eh_pedra"] ?? false;
    
    //calcula o valor de venda
    static get_valor = function()
    {
        var _valor = valor;
        
        //se for minerio, aplica o valor minerio
        if (!eh_pedra)
        {
            _valor = valor * (1 + upgrade_valor("valor_minerio") / 100);
        }
        
        return ceil(_valor);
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
        eh_pedra:       true
    }),
    
    b1_rocha1: new cria_minerio(
    {
        nome:           "Ametilita",
        tipo:           "rocha",
        sprite:         1,
        cor:            cor_b1_rocha1,
        valor:          5,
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
        valor:          20,
        peso:           6,
        vida:           200,
        tempo_refina:   6 * FPS
    }),
    
    b1_rocha3: new cria_minerio(
    {
        nome:           "Sapônix",
        tipo:           "rocha",
        sprite:         3,
        cor:            cor_b1_rocha3,
        valor:          40,
        peso:           10,
        vida:           400,
        tempo_refina:   12 * FPS,
        picareta:       1
    }),
    
    //refinados
    b1_rocha1_refinado: new cria_minerio(
    {
        nome:           "[cor_minerio_refinado]Barra de Ametilita[/]",
        tipo:           "rocha",
        sprite:         0,
        cor:            cor_b1_rocha1,
        valor:          10,
        peso:           4,
        tempo_refina:   6 * FPS
    }),
    
    b1_rocha2_refinado: new cria_minerio(
    {
        nome:           "[cor_minerio_refinado]Barra de Malacuru[/]",
        tipo:           "rocha",
        sprite:         1,
        cor:            cor_b1_rocha2,
        valor:          40,
        peso:           6,
        tempo_refina:   12 * FPS
    }),
    
    b1_rocha3_refinado: new cria_minerio(
    {
        nome:           "[cor_minerio_refinado]Barra de Sapônix[/]",
        tipo:           "rocha",
        sprite:         2,
        cor:            cor_b1_rocha3,
        valor:          40,
        peso:           6,
        tempo_refina:   12 * FPS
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
    
    b1_rocha3_especial: new cria_minerio(
    {
        nome:           "[rainbow]Barra de Sapônix[/]",
        tipo:           "rocha",
        sprite:         2,
        cor:            cor_b1_rocha3,
        valor:          1000,
        peso:           10
    }),
    
    #endregion
    
    #region Bioma 2
    
    //brutos
    b2_pedra: new cria_minerio(
    {
        nome:           "Pedra 2",
        tipo:           "pedra",
        sprite:         5,
        cor:            cor_b2_pedra,
        valor:          15,
        peso:           5,
        vida:           200,
        picareta:       1
    }),
    
    #endregion
    
    #region Cristais
       
    b1_cristal: new cria_minerio(
    {
        nome:           "Pererita",
        tipo:           "cristal",
        sprite:         4,
        cor:            cor_b1_cristal,
        peso:           2,
        vida:           50
    }),
    
    #endregion
}