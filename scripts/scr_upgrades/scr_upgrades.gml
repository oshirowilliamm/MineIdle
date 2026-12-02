function cria_upgrade(_info) constructor
{
    nome            = _info.nome;
    descricao       = _info.descricao;
    sprite          = _info.sprite;
    custo_base      = _info.custo_base;
    level_max       = _info.level_max;
    level_atual     = 0;
    aumento_custo   = _info.aumento_custo;          //multiplicador do custo
    valor_base      = _info.valor_base;             //valor no level 0
    incremento      = _info.incremento;             //quanto soma por level
    sufixo          = _info[$ "sufixo"] ?? "";      //sufixo na descrição
    soma_em         = _info[$ "soma_em"] ?? "";     //se for upgrade repetido, soma seu valor
    
    //calcula o custo do prox nivel
    static get_custo = function()
    {
        return custo_base * power(aumento_custo, level_atual);
    }
    
    //calcula o valor do efeito
    static get_valor = function(_level = level_atual)
    {
        return valor_base + (_level * incremento);
    }
}

global.upgrades =
{
    inicio: new cria_upgrade(
    {
        nome:           "Cogumelo Mágico!",
        descricao:      "Desbloqueia os [cor_venda]upgrades[/].",
        sprite:         0,
        custo_base:     0,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     1
    }),
    
    #region STATUS (atributos base do sapo)
    
    stamina: new cria_upgrade(
    {
        nome:           "Estamina I",
        descricao:      "Aumenta a [cor_stamina]estamina[/] em [cor_valor]10[/].",
        sprite:         0,
        custo_base:     20,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     50,
        incremento:     10
    }),
    
    stamina2: new cria_upgrade(
    {
        nome:           "Estamina II",
        descricao:      "Aumenta a [cor_stamina]estamina[/] em [cor_valor]50[/].",
        sprite:         0,
        custo_base:     20,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        soma_em:        "stamina"
    }),
    
    stamina3: new cria_upgrade(
    {
        nome:           "Estamina III",
        descricao:      "Aumenta a [cor_stamina]estamina[/] em [cor_valor]100[/].",
        sprite:         0,
        custo_base:     20,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     100,
        soma_em:        "stamina"
    }),
    
    velocidade: new cria_upgrade(
    {
        nome:           "Velocidade Anfíbia",
        descricao:      "Aumenta sua velocidade de movimentação.",
        sprite:         5,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     100,
        incremento:     10,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region EQUIP (ferramentas e utilitários)
    
    mochila: new cria_upgrade(
    {
        nome:           "Mochila I",
        descricao:      "Aumenta a [cor_mochila]capacidade da mochila[/] em [cor_valor]10kg[/].",
        sprite:         1,
        custo_base:     30,
        level_max:      5,
        aumento_custo:  1.6,
        valor_base:     30,
        incremento:     10,
        sufixo:         "kg"
    }),
    
    mochila2: new cria_upgrade(
    {
        nome:           "Mochila II",
        descricao:      "Aumenta a [cor_mochila]capacidade da mochila[/] em [cor_valor]50kg[/].",
        sprite:         1,
        custo_base:     30,
        level_max:      5,
        aumento_custo:  1.6,
        valor_base:     0,
        incremento:     50,
        sufixo:         "kg",
        soma_em:        "mochila"
    }),
    
    mochila3: new cria_upgrade(
    {
        nome:           "Mochila III",
        descricao:      "Aumenta a [cor_mochila]capacidade da mochila[/] em [cor_valor]100kg[/].",
        sprite:         1,
        custo_base:     30,
        level_max:      5,
        aumento_custo:  1.6,
        valor_base:     0,
        incremento:     100,
        sufixo:         "kg",
        soma_em:        "mochila"
    }),
    
    alcance_lanterna: new cria_upgrade(
    {
        nome:           "Lanterna",
        descricao:      "Aumenta o [cor_lanterna]alcance da lanterna[/] em [cor_valor]10[/].",
        sprite:         2,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     30,
        incremento:     10
    }),
    
    alcance_coleta: new cria_upgrade(
    {
        nome:           "Ímã de Coleta",
        descricao:      "Aumenta o [cor_minerio]alcance de coleta[/] dos minérios em [cor_valor]20[/].",
        sprite:         6,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     25,
        incremento:     20
    }),
    
    #endregion
    
    #region MINERAR (picareta e dano)
    
    dano_picareta: new cria_upgrade(
    {
        nome:           "Dano da Picareta I",
        descricao:      "Aumenta o [cor_picareta]dano da picareta[/] em [cor_valor]10%[/].",
        sprite:         9,
        custo_base:     50,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    dano_picareta2: new cria_upgrade(
    {
        nome:           "Dano da Picareta II",
        descricao:      "Aumenta o [cor_picareta]dano da picareta[/] em [cor_valor]50%[/].",
        sprite:         9,
        custo_base:     50,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%",
        soma_em:        "dano_picareta"
    }),
    
    dano_picareta3: new cria_upgrade(
    {
        nome:           "Dano da Picareta III",
        descricao:      "Aumenta o [cor_picareta]dano da picareta[/] em [cor_valor]100%[/].",
        sprite:         9,
        custo_base:     50,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     100,
        sufixo:         "%",
        soma_em:        "dano_picareta"
    }),
    
    chance_critico: new cria_upgrade(
    {
        nome:           "Golpe Crítico",
        descricao:      "Aumenta a [cor_picareta]chance de crítico[/] da picareta em [cor_valor]5%[/].",
        sprite:         3,
        custo_base:     50,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    critico_stamina: new cria_upgrade(
    {
        nome:           "Estamina de Crítico",
        descricao:      "Sempre que você der um [cor_picareta]dano crítico[/], tem [cor_valor]5%[/] de chance de recuperar [cor_stamina]estamina[/]",
        sprite:         0,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    drop_duplo: new cria_upgrade(
    {
        nome:           "Drop Duplo",
        descricao:      "Aumenta a chance do minério deixar [cor_minerio]2 drops[/] em [cor_valor]5%[/].",
        sprite:         4,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region MINA (geração do mundo)
    
    mais_minerios: new cria_upgrade(
    {
        nome:           "Mais Minérios",
        descricao:      "Aumenta a chance de aparecer [cor_minerio]minério[/] em [cor_valor]50%[/].",
        sprite:         7,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%"
    }),
    
    desbloqueia_picaretas: new cria_upgrade(
    {
        nome:           "Abrir Loja de Picaretas",
        descricao:      "Desbloqueia a [raibow]Loja de Picaretas[/].",
        sprite:         10,
        custo_base:     50,
        level_max:      1,
        aumento_custo:  1,
        valor_base:     0,
        incremento:     1   
    }),
    
    desbloqueia_cristal: new cria_upgrade(
    {
        nome:           "Cristais!!",
        descricao:      "Desbloqueia o [cor_b1_cristal]Cristal Diarã[/] na mina.",
        sprite:         7,
        custo_base:     500,
        level_max:      1,
        aumento_custo:  1,
        valor_base:     0,
        incremento:     1
    }),
    
    mais_cristais: new cria_upgrade(
    {
        nome:           "Mais Cristais",
        descricao:      "Aumenta a chance de aparecer [cor_minerio]cristais[/] em [cor_valor]50%[/].",
        sprite:         7,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%"
    }),
    
    bloco_explosivo: new cria_upgrade(
    {
        nome:           "Blocos Explosivos!",
        descricao:      "Aumenta a chance de aparecer [cor_picareta]blocos explosivos[/] em [cor_valor]2%[/].",
        sprite:         7,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     2,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region VENDA (multiplicadores de dinheiro)
    
    valor_minerio: new cria_upgrade(
    {
        nome:           "Valor dos Minérios I",
        descricao:      "Aumenta o [cor_venda]valor de venda[/] dos minérios em [cor_valor]50%[/].",
        sprite:         10,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%"
    }),
    
    valor_minerio2: new cria_upgrade(
    {
        nome:           "Valor dos Minérios II",
        descricao:      "Aumenta o [cor_venda]valor de venda[/] dos minérios em [cor_valor]100%[/].",
        sprite:         10,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     100,
        sufixo:         "%",
        soma_em:        "valor_minerio"
    }),
    
    valor_minerio3: new cria_upgrade(
    {
        nome:           "Valor dos Minérios III",
        descricao:      "Aumenta o [cor_venda]valor de venda[/] dos minérios em [cor_valor]500%[/].",
        sprite:         10,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     500,
        sufixo:         "%",
        soma_em:        "valor_minerio"
    }),
    
    #endregion
    
    #region REFINAÇÃO LESMA
    
    desbloqueia_lesma: new cria_upgrade(
    {
        nome:           "Desbloqueia a Refinação",
        descricao:      "Desbloqueia a [rainbow]Lesma[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1,
        valor_base:     1,
        incremento:     1
    }),
    
    velocidade_digestao: new cria_upgrade(
    {
        nome:           "Velocidade da Digestão I",
        descricao:      "Aumenta a [cor_lesma]velocidade da digestão da lesma[/] em [cor_valor]100%[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     100,
        sufixo:         "%"
    }),
    
    velocidade_digestao2: new cria_upgrade(
    {
        nome:           "Velocidade da Digestão II",
        descricao:      "Aumenta a [cor_lesma]velocidade da digestão da lesma[/] em [cor_valor]200%[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     200,
        sufixo:         "%",
        soma_em:        "velocidade_digestao"
    }),
    
    velocidade_digestao3: new cria_upgrade(
    {
        nome:           "Velocidade da Digestão III",
        descricao:      "Aumenta a [cor_lesma]velocidade da digestão da lesma[/] em [cor_valor]500%[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     500,
        sufixo:         "%",
        soma_em:        "velocidade_digestao"
    }),
    
    espacos_barriga: new cria_upgrade(
    {
        nome:           "Espaços na Barriga I",
        descricao:      "Aumenta os [cor_lesma]espaços da lesma[/] em [cor_valor]1[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     1,
        incremento:     1
    }),
    
    espacos_barriga2: new cria_upgrade(
    {
        nome:           "Espaços na Barriga II",
        descricao:      "Aumenta os [cor_lesma]espaços da lesma[/] em [cor_valor]2[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     2,
        soma_em:        "espacos_barriga"
    }),
    
    espacos_barriga3: new cria_upgrade(
    {
        nome:           "Espaços na Barriga III",
        descricao:      "Aumenta os [cor_lesma]espaços da lesma[/] em [cor_valor]2[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     2,
        soma_em:        "espacos_barriga"
    }),
    
    capacidade_slot: new cria_upgrade(
    {
        nome:           "Capacidade Digestiva I",
        descricao:      "Aumenta a [cor_lesma]capacidade dos slots[/] em [cor_valor]5[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     5,
        incremento:     5
    }),
    
    capacidade_slot2: new cria_upgrade(
    {
        nome:           "Capacidade Digestiva II",
        descricao:      "Aumenta a [cor_lesma]capacidade dos slots[/] em [cor_valor]10[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     10,
        soma_em:        "capacidade_slot"
    }),
    
    capacidade_slot3: new cria_upgrade(
    {
        nome:           "Capacidade Digestiva III",
        descricao:      "Aumenta a [cor_lesma]capacidade dos slots[/] em [cor_valor]10[/].",
        sprite:         8,
        custo_base:     30,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     10,
        soma_em:        "capacidade_slot"
    }),
    
    #endregion
}


//função para consultar o upgrade
function upgrade_valor(_id)
{
    //pegando o valor do upgrade
    var _valor = global.upgrades[$ _id].get_valor();
    
    //se for upgrade repetido, soma os valores
    var _chaves = struct_get_names(global.upgrades);
    
    for (var i = 0; i < array_length(_chaves); i++)
    {
        var _upgrade = global.upgrades[$ _chaves[i]];
        
        if (_upgrade.soma_em == _id)
        {
            _valor += _upgrade.get_valor();
        }
    }
    
    //retornando o valor
    return _valor;
}