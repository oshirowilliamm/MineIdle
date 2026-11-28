function cria_upgrade(_info) constructor
{
    nome            = _info.nome;
    descricao       = _info.descricao;
    sprite          = _info.sprite;
    custo_base      = _info.custo_base;
    level_max       = _info.level_max;
    level_atual     = 0;
    aumento_custo   = _info.aumento_custo;      //multiplicador do custo
    valor_base      = _info.valor_base;         //valor no level 0
    incremento      = _info.incremento;         //quanto soma por level
    sufixo          = _info[$ "sufixo"] ?? "";  //opcional
    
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
    #region STATUS (atributos base do sapo)
    
    status_stamina: new cria_upgrade(
    {
        nome:           "Estamina I",
        descricao:      "Aumenta sua capacidade de estamina.",
        sprite:         0,
        custo_base:     20,
        level_max:      1,
        aumento_custo:  1.5,
        valor_base:     100,
        incremento:     50
    }),
    
    status_velocidade: new cria_upgrade(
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
    
    equip_mochila: new cria_upgrade(
    {
        nome:           "Mochila I",
        descricao:      "Aumenta a capacidade da sua mochila na mina.",
        sprite:         1,
        custo_base:     30,
        level_max:      5,
        aumento_custo:  1.6,
        valor_base:     30,
        incremento:     10,
        sufixo:         "kg"
    }),
    
    equip_alcance_lanterna: new cria_upgrade(
    {
        nome:           "Alcance da Lanterna",
        descricao:      "Aumenta o alcance da lanterna.",
        sprite:         2,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     .3,
        incremento:     .1
    }),
    
    equip_ima_coleta: new cria_upgrade(
    {
        nome:           "Imã de Coleta",
        descricao:      "Aumenta o alcance de coleta dos minérios.",
        sprite:         6,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     25,
        incremento:     5
    }),
    
    #endregion
    
    #region AÇÃO (ato de minerar)
    
    acao_chance_critico: new cria_upgrade(
    {
        nome:           "Chance de Crítico",
        descricao:      "Ao minerar, tem chance de um golpe crítico que causa o dobro de dano.",
        sprite:         3,
        custo_base:     50,
        level_max:      5,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    acao_drop_duplo: new cria_upgrade(
    {
        nome:           "Chance do Drop",
        descricao:      "Chance do bloco deixar 2 drops em vez de 1.",
        sprite:         4,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    acao_custo_stamina: new cria_upgrade(
    {
        nome:           "Sapo Bruto!",
        descricao:      "Minérios consomem menos estamina.",
        sprite:         12,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region MINA (geração do mundo)
    
    mina_mais_minerios: new cria_upgrade(
    {
        nome:           "Mais Minérios",
        descricao:      "Aparece mais minérios do que pedras.",
        sprite:         7,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    mina_minerios_raros: new cria_upgrade(
    {
        nome:           "Minérios Raros!",
        descricao:      "Minérios raros começam a aparecer antes.",
        sprite:         8,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region VENDA (multiplicadores de dinheiro)
    
    venda_valor_bruto: new cria_upgrade(
    {
        nome:           "Aumenta Valor do Minério",
        descricao:      "Aumenta o valor de venda dos minérios.",
        sprite:         9,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%"
    }),
    
    venda_valor_puro: new cria_upgrade(
    {
        nome:           "Aumenta Valor do Minério Puro",
        descricao:      "Aumenta o valor de venda dos minérios puros.",
        sprite:         10,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%"
    }),
    
    venda_valor_refinado: new cria_upgrade(
    {
        nome:           "Aumenta Valor do Minério Refinado",
        descricao:      "Aumenta o valor de venda dos minérios refinados.",
        sprite:         11,
        custo_base:     30,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%"
    })
    
    #endregion
}


//função para consultar o upgrade
function upgrade_valor(_id)
{
    var _valor = global.upgrades[$ _id].get_valor();
    
    return _valor;
}