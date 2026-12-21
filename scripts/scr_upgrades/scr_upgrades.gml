function cria_upgrade(_info) constructor
{
    nome            = _info.nome;
    descricao       = _info.descricao;
    sprite          = _info.sprite;
    custo_base      = _info[$ "custo_base"] ?? 0; 
    cristal         = _info[$ "cristal"] ?? "";
    custo_cristal   = _info[$ "custo_cristal"] ?? 0;
    level_max       = _info[$ "level_max"] ?? 5;
    level_atual     = 0;
    aumento_custo   = _info[$ "aumento_custo"] ?? 1.2;        //multiplicador do custo
    valor_base      = _info.valor_base;                     //valor no level 0
    incremento      = _info.incremento;                     //quanto soma por level
    sufixo          = _info[$ "sufixo"] ?? "";              //sufixo na descrição
    soma_em         = _info[$ "soma_em"] ?? "";             //se for upgrade repetido, soma seu valor
    
    //calcula o custo do prox nivel
    static get_custo = function()
    {
        var _custo   = custo_base * power(aumento_custo, level_atual);
        var _upgrade = 1 - (upgrade_valor("valor_upgrade_moeda") / 100);
        
        return ceil(_custo * _upgrade);
    }
    
    //calcula o custo em cristal
    static get_custo_cristal = function()
    {
        var _custo   = custo_cristal * power(aumento_custo, level_atual);
        var _upgrade = 1 - (upgrade_valor("valor_upgrade_cristal") / 100);
        
        return ceil(_custo * _upgrade);
    }
    
    //calcula o valor do efeito
    static get_valor = function(_level = level_atual)
    {
        return valor_base + (_level * incremento);
    }
    
    //metodo para verificar se tem cristal o suficiente
    static tem_cristal = function()
    {
        //se n tem cristal, so retorna true
        if (cristal == "")
        {
            return true;
        }
        //se tem
        else
        {
            var _cristais = global.inventario_global.minerios[$ cristal] ?? 0;
            
            //se tem cristais o suficiente
            if (_cristais >= get_custo_cristal())
            {
                return true;
            }
        }
        
        return false;
    }
}

global.upgrades =
{
    inicio: new cria_upgrade(
    {
        nome:           "Dedos Rápidos",
        descricao:      "Permite minerar segurando o botão do mouse",
        sprite:         0,
        custo_base:     0,
        level_max:      1,
        valor_base:     0,
        incremento:     1
    }),
    
    #region STATUS (atributos base do sapo)
    
    stamina: new cria_upgrade(
    {
        nome:           "Estamina I",
        descricao:      "Aumenta a [cor_stamina]estamina[/] em [cor_valor]10%[/]",
        sprite:         1,
        custo_base:     15,
        level_max:      10,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    stamina2: new cria_upgrade(
    {
        nome:           "Estamina II",
        descricao:      "Aumenta a [cor_stamina]estamina[/] em [cor_valor]30%[/]",
        sprite:         1,
        custo_base:     500,
        level_max:      10,
        valor_base:     0,
        incremento:     30,
        sufixo:         "%",
        soma_em:        "stamina"
    }),
    
    stamina3: new cria_upgrade(
    {
        nome:           "Estamina III",
        descricao:      "Aumenta a [cor_stamina]estamina[/] em [cor_valor]300%[/]",
        sprite:         1,
        custo_base:     99999,
        level_max:      10,
        valor_base:     0,
        incremento:     300,
        sufixo:         "%",
        soma_em:        "stamina"
    }),
    
    velocidade: new cria_upgrade(
    {
        nome:           "Velocidade Anfíbia I",
        descricao:      "Aumenta sua velocidade de movimentação em [cor_valor]5%[/]",
        sprite:         7,
        custo_base:     40,
        level_max:      5,
        valor_base:     100,
        incremento:     5,
        sufixo:         "%"
    }),
    
    velocidade2: new cria_upgrade(
    {
        nome:           "Velocidade Anfíbia II",
        descricao:      "Aumenta sua velocidade de movimentação em [cor_valor]50%[/]",
        sprite:         7,
        custo_base:     99999,
        level_max:      5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%",
        soma_em:        "velocidade"
    }),
    
    perde_menos: new cria_upgrade(
    {
        nome:           "Perde Menos Minérios I",
        descricao:      "Você perde [cor_valor]15%[/] menos minérios ao desmaiar",
        sprite:         0,
        custo_base:     30,
        level_max:      1,
        valor_base:     0,
        incremento:     15,
        sufixo:         "%"
    }),
    
    perde_menos2: new cria_upgrade(
    {
        nome:           "Perde Menos Minérios II",
        descricao:      "Você perde [cor_valor]30%[/] menos minérios ao desmaiar",
        sprite:         0,
        custo_base:     99999,
        valor_base:     0,
        incremento:     30,
        sufixo:         "%",
        soma_em:        "perde_menos"
    }),
    
    stamina_velocidade: new cria_upgrade(
    {
        nome:           "Pressa I",
        descricao:      "Você fica [cor_valor]20%[/] mais veloz quando a estamina tiver baixa",
        sprite:         0,
        cristal:        "b1_cristal",
        custo_cristal:  20,
        level_max:      5,
        valor_base:     0,
        incremento:     20,
        sufixo:         "%"
    }),
    
    stamina_dano: new cria_upgrade(
    {
        nome:           "Fúria Fofa I",
        descricao:      "Seu dano aumenta em [cor_valor]20%[/] quando a estamina tiver baixa",
        sprite:         0,
        cristal:        "b1_cristal",
        custo_cristal:  99999,
        level_max:      5,
        valor_base:     0,
        incremento:     20,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region EQUIP (ferramentas e utilitários)
    
    mochila: new cria_upgrade(
    {
        nome:           "Mochila I",
        descricao:      "Aumenta a [cor_mochila]capacidade da mochila[/] em [cor_valor]10kg[/]",
        sprite:         2,
        custo_base:     15,
        level_max:      10,
        valor_base:     30,
        incremento:     10,
        sufixo:         "kg"
    }),
    
    mochila2: new cria_upgrade(
    {
        nome:           "Mochila II",
        descricao:      "Aumenta a [cor_mochila]capacidade da mochila[/] em [cor_valor]35kg[/]",
        sprite:         2,
        custo_base:     500,
        level_max:      10,
        valor_base:     0,
        incremento:     35,
        sufixo:         "kg",
        soma_em:        "mochila"
    }),
    
    mochila3: new cria_upgrade(
    {
        nome:           "Mochila III",
        descricao:      "Aumenta a [cor_mochila]capacidade da mochila[/] em [cor_valor]120kg[/]",
        sprite:         2,
        custo_base:     99999,
        level_max:      10,
        valor_base:     0,
        incremento:     120,
        sufixo:         "kg",
        soma_em:        "mochila"
    }),
    
    alcance_lanterna: new cria_upgrade(
    {
        nome:           "Lanterna I",
        descricao:      "Aumenta o [cor_lanterna]alcance da lanterna[/] em [cor_valor]40%[/]",
        sprite:         5,
        custo_base:     20,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     40,
        sufixo:         "%"
    }),
    
    alcance_lanterna2: new cria_upgrade(
    {
        nome:           "Lanterna II",
        descricao:      "Aumenta o [cor_lanterna]alcance da lanterna[/] em [cor_valor]200%[/]",
        sprite:         5,
        custo_base:     99999,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     200,
        sufixo:         "%",
        soma_em:        "alcance_lanterna"
    }),
    
    peso_itens: new cria_upgrade(
    {
        nome:           "Itens Leves I",
        descricao:      "Diminui o peso dos itens em [cor_valor]0.5kg[/]",
        sprite:         16,
        custo_base:     40,
        valor_base:     0,
        incremento:     .5
    }),
    
    peso_itens2: new cria_upgrade(
    {
        nome:           "Itens Leves II",
        descricao:      "Diminui o peso dos itens em [cor_valor]5kg[/]",
        sprite:         16,
        custo_base:     40,
        valor_base:     0,
        incremento:     5,
        soma_em:        "peso_itens"
    }),
    
    alcance_coleta: new cria_upgrade(
    {
        nome:           "Ímã de Coleta I",
        descricao:      "Aumenta o [cor_minerio]alcance de coleta[/] dos minérios em [cor_valor]100%[/]",
        sprite:         10,
        custo_base:     15,
        level_max:      1,
        valor_base:     0,
        incremento:     100,
        sufixo:         "%"
    }),
    
    alcance_coleta2: new cria_upgrade(
    {
        nome:           "Ímã de Coleta II",
        descricao:      "Aumenta o [cor_minerio]alcance de coleta[/] dos minérios em [cor_valor]200%[/]",
        sprite:         10,
        custo_base:     15,
        level_max:      1,
        valor_base:     0,
        incremento:     200,
        sufixo:         "%",
        soma_em:        "alcance_coleta"
    }),
    
    botao_voltar: new cria_upgrade(
    {
        nome:           "Botão Voltar",
        descricao:      "Desbloqueia o botão de voltar para o início da mina",
        sprite:         0,
        custo_base:     99999,
        level_max:      1,
        valor_base:     0,
        incremento:     1
    }),
    
    #endregion
    
    #region MINERAR (picareta e dano)
    
    dano_picareta: new cria_upgrade(
    {
        nome:           "Dano da Picareta I",
        descricao:      "Aumenta o [cor_picareta]dano da picareta[/] em [cor_valor]30%[/]",
        sprite:         3,
        custo_base:     25,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     30,
        sufixo:         "%"
    }),
    
    dano_picareta2: new cria_upgrade(
    {
        nome:           "Dano da Picareta II",
        descricao:      "Aumenta o [cor_picareta]dano da picareta[/] em [cor_valor]50%[/]",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  40,
        aumento_custo:  1.5,
        valor_base:     0,
        incremento:     50,
        sufixo:         "%",
        soma_em:        "dano_picareta"
    }),
    
    dano_picareta3: new cria_upgrade(
    {
        nome:           "Dano da Picareta III",
        descricao:      "Aumenta o [cor_picareta]dano da picareta[/] em [cor_valor]200%[/]",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  99999,
        valor_base:     0,
        incremento:     200,
        sufixo:         "%",
        soma_em:        "dano_picareta"
    }),
    
    velocidade_picareta: new cria_upgrade(
    {
        nome:           "Velocidade da Picareta I",
        descricao:      "Aumenta a [cor_picareta]velocidade da picareta[/] em [cor_valor]5%[/]",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  5,
        level_max:      10,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    velocidade_picareta2: new cria_upgrade(
    {
        nome:           "Velocidade da Picareta II",
        descricao:      "Aumenta a [cor_picareta]velocidade da picareta[/] em [cor_valor]15%[/]",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  50,
        level_max:      10,
        valor_base:     0,
        incremento:     15,
        sufixo:         "%",
        soma_em:        "velocidade_picareta"
    }),
    
    impacto: new cria_upgrade(
    {
        nome:           "Impacto da Picareta",
        descricao:      "Ao atingir um bloco, dá dano aos blocos ao redor.",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  2,
        level_max:      1,
        valor_base:     0,
        incremento:     1
    }),
    
    impacto_chance: new cria_upgrade(
    {
        nome:           "Chance do Impacto I",
        descricao:      "Aumenta a chance do impacto em [cor_valor]2%[/].",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  5,
        level_max:      10,
        valor_base:     10,
        incremento:     1,
        sufixo:         "%"
    }),
    
    impacto_dano: new cria_upgrade(
    {
        nome:           "Dano do Impacto I",
        descricao:      "Aumenta o dano do impacto em [cor_valor]10%[/].",
        sprite:         3,
        cristal:        "b1_cristal",
        custo_cristal:  5,
        level_max:      10,
        valor_base:     20,
        incremento:     10,
        sufixo:         "%"
    }),
    
    chance_critico: new cria_upgrade(
    {
        nome:           "Golpe Crítico",
        descricao:      "Aumenta a [cor_picareta]chance de crítico[/] da picareta em [cor_valor]1%[/]",
        sprite:         6,
        cristal:        "b1_cristal",
        custo_cristal:  2,
        level_max:      10,
        valor_base:     0,
        incremento:     1,
        sufixo:         "%"
    }),
    
    dano_critico: new cria_upgrade(
    {
        nome:           "Dano do Crítico I",
        descricao:      "Aumenta o [cor_picareta]dano do crítico[/] da picareta em [cor_valor]0.25[/]",
        sprite:         6,
        cristal:        "b1_cristal",
        custo_cristal:  5,
        level_max:      3,
        aumento_custo:  1.5,
        valor_base:     1.5,
        incremento:     0.25
    }),
    
    critico_stamina: new cria_upgrade(
    {
        nome:           "Estamina de Crítico",
        descricao:      "Sempre que você der um [cor_picareta]dano crítico[/], tem [cor_valor]5%[/] de chance de recuperar [cor_stamina]estamina[/]",
        sprite:         12,
        cristal:        "b1_cristal",
        custo_cristal:  10,
        level_max:      3,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    drop_duplo: new cria_upgrade(
    {
        nome:           "Drop Duplo I",
        descricao:      "Minério tem [cor_valor]5%[/] de chance de [cor_minerio]drop duplo[/]",
        sprite:         0,
        cristal:        "b1_cristal",
        custo_cristal:  5,
        level_max:      10,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    drop_duplo2: new cria_upgrade(
    {
        nome:           "Drop Duplo II",
        descricao:      "Minério tem [cor_valor]15%[/] de chance de [cor_minerio]drop duplo[/]",
        sprite:         0,
        cristal:        "b1_cristal",
        custo_cristal:  30,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%",
        soma_em:        "drop_duplo"
    }),
    
    drop_triplo: new cria_upgrade(
    {
        nome:           "Drop Triplo I",
        descricao:      "Minério tem [cor_valor]5%[/] de chance de [cor_minerio]drop triplo[/]",
        sprite:         0,
        cristal:        "b1_cristal",
        custo_cristal:  40,
        level_max:      10,
        valor_base:     0,
        incremento:     5,
        sufixo:         "%"
    }),
    
    #endregion
    
    #region MINA (geração do mundo)
    
    desbloqueia_cristal: new cria_upgrade(
    {
        nome:           "Cristais!!",
        descricao:      "Desbloqueia o [cor_b1_cristal]Cristal Pererita[/] na mina",
        sprite:         8,  
        custo_base:     20,
        level_max:      1,
        valor_base:     0,
        incremento:     1
    }),
    
    mais_minerios: new cria_upgrade(
    {
        nome:           "Mais Minérios I",
        descricao:      "Aumenta a chance de aparecer [cor_minerio]minério[/] em [cor_valor]30%[/]",
        sprite:         4,
        custo_base:     25,
        valor_base:     0,
        incremento:     30,
        sufixo:         "%"
    }),
    
    mais_minerios2: new cria_upgrade(
    {
        nome:           "Mais Minérios II",
        descricao:      "Aumenta a chance de aparecer [cor_minerio]minério[/] em [cor_valor]40%[/]",
        sprite:         4,
        custo_base:     150,
        valor_base:     0,
        incremento:     40,
        sufixo:         "%",
        soma_em:        "mais_minerios"
    }),
    
    mais_cristais: new cria_upgrade(
    {
        nome:           "Mais Cristais I",
        descricao:      "Aumenta a chance de aparecer [cor_minerio]cristais[/] em [cor_valor]20%[/]",
        sprite:         9,
        custo_base:     30,
        valor_base:     0,
        incremento:     20,
        sufixo:         "%"
    }),
    
    mais_cristais2: new cria_upgrade(
    {
        nome:           "Mais Cristais II",
        descricao:      "Aumenta a chance de aparecer [cor_minerio]cristais[/] em [cor_valor]100%[/]",
        sprite:         9,
        custo_base:     99999,
        valor_base:     0,
        incremento:     100,
        sufixo:         "%",
        soma_em:        "mais_cristais"
    }),
    
    minerio_moeda: new cria_upgrade(
    {
        nome:           "Minério Capitalista I",
        descricao:      "Aumenta a chance do minério deixar moedas em [cor_valor]1%[/]",
        sprite:         11,
        custo_base:     100,
        valor_base:     0,
        incremento:     1
    }),
    
    #endregion
    
    #region VENDA (multiplicadores de dinheiro)
    
    valor_minerio: new cria_upgrade(
    {
        nome:           "Valor dos Minérios I",
        descricao:      "Aumenta o [cor_venda]valor de venda[/] dos minérios em [cor_valor]20%[/]",
        sprite:         11,
        cristal:        "b1_cristal",
        custo_cristal:  10,
        valor_base:     0,
        aumento_custo:  1.7,
        level_max:      3,
        incremento:     20,
        sufixo:         "%"
    }),
    
    valor_minerio2: new cria_upgrade(
    {
        nome:           "Valor dos Minérios II",
        descricao:      "Aumenta o [cor_venda]valor de venda[/] dos minérios em [cor_valor]50%[/]",
        sprite:         11,
        cristal:        "b1_cristal",
        custo_cristal:  40,
        valor_base:     0,
        aumento_custo:  1.5,
        level_max:      3,
        incremento:     50,
        sufixo:         "%",
        soma_em:        "valor_minerio"
    }),
    
    valor_minerio3: new cria_upgrade(
    {
        nome:           "Valor dos Minérios III",
        descricao:      "Aumenta o [cor_venda]valor de venda[/] dos minérios em [cor_valor]100%[/]",
        sprite:         11,
        custo_base:     99999,
        valor_base:     0,
        aumento_custo:  1.5,
        level_max:      3,
        incremento:     100,
        sufixo:         "%",
        soma_em:        "valor_minerio"
    }),
    
    desbloqueia_picaretas: new cria_upgrade(
    {
        nome:           "Abrir Loja de Picaretas",
        descricao:      "Desbloqueia a [rainbow]Loja de Picaretas[/]",
        sprite:         0,
        cristal:        "b1_cristal",
        custo_cristal:  20,
        level_max:      1,
        valor_base:     0,
        incremento:     1
    }),
    
    valor_upgrade_moeda: new cria_upgrade(
    {
        nome:           "Valor dos Upgrades I",
        descricao:      "Diminui o [cor_venda]valor de moedas dos upgrades[/] em [cor_valor]10%[/]",
        sprite:         11,
        cristal:        "b1_cristal",
        custo_cristal:  10,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    valor_upgrade_cristal: new cria_upgrade(
    {
        nome:           "Cristal dos Upgrades I",
        descricao:      "Diminui o [cor_venda]valor de cristais dos upgrades[/] em [cor_valor]10%[/]",
        sprite:         11,
        custo_base:     99999,
        valor_base:     0,
        incremento:     10,
        sufixo:         "%"
    }),
    
    valor_picareta: new cria_upgrade(
    {
        nome:           "Valor das Picaretas I",
        descricao:      "Diminui o [cor_venda]valor das picaretas[/] em [cor_valor]1 minério[/]",
        sprite:         11,
        custo_base:     99999,
        valor_base:     0,
        incremento:     1
    }),
    
    critico_venda: new cria_upgrade(
    {
        nome:           "Crítico de Venda",
        descricao:      "Tem [cor_valor]5%[/] de chance do minério vender pelo [cor_venda]dobro do valor[/]",
        sprite:         11,
        custo_base:     99999,
        level_max:      1,
        valor_base:     0,
        incremento:     5
    }),
    
    #endregion
    
    #region REFINAÇÃO LESMA
    
    desbloqueia_lesma: new cria_upgrade(
    {
        nome:           "Desbloqueia a Refinação",
        descricao:      "Desbloqueia a [rainbow]Lesma[/]",
        sprite:         14,
        custo_base:     99999,
        level_max:      1,
        valor_base:     0,
        incremento:     1
    }),
    
    velocidade_digestao: new cria_upgrade(
    {
        nome:           "Velocidade da Digestão I",
        descricao:      "Aumenta a [cor_lesma]velocidade da digestão da lesma[/] em [cor_valor]100%[/]",
        sprite:         14,
        custo_base:     60,
        valor_base:     0,
        incremento:     100,
        sufixo:         "%"
    }),
    
    velocidade_digestao2: new cria_upgrade(
    {
        nome:           "Velocidade da Digestão II",
        descricao:      "Aumenta a [cor_lesma]velocidade da digestão da lesma[/] em [cor_valor]400%[/]",
        sprite:         14,
        custo_base:     1200,
        valor_base:     0,
        incremento:     400,
        sufixo:         "%",
        soma_em:        "velocidade_digestao"
    }),
    
    velocidade_digestao3: new cria_upgrade(
    {
        nome:           "Velocidade da Digestão III",
        descricao:      "Aumenta a [cor_lesma]velocidade da digestão da lesma[/] em [cor_valor]1000%[/]",
        sprite:         14,
        custo_base:     30000,
        valor_base:     0,
        incremento:     1000,
        sufixo:         "%",
        soma_em:        "velocidade_digestao"
    }),
    
    espacos_barriga: new cria_upgrade(
    {
        nome:           "Espaços na Barriga I",
        descricao:      "Aumenta os [cor_lesma]espaços da lesma[/] em [cor_valor]1[/]",
        sprite:         15,
        custo_base:     120,
        level_max:      1,
        valor_base:     1,
        incremento:     1
    }),
    
    espacos_barriga2: new cria_upgrade(
    {
        nome:           "Espaços na Barriga II",
        descricao:      "Aumenta os [cor_lesma]espaços da lesma[/] em [cor_valor]2[/]",
        sprite:         15,
        custo_base:     2000,
        level_max:      1,
        valor_base:     0,
        incremento:     2,
        soma_em:        "espacos_barriga"
    }),
    
    espacos_barriga3: new cria_upgrade(
    {
        nome:           "Espaços na Barriga III",
        descricao:      "Aumenta os [cor_lesma]espaços da lesma[/] em [cor_valor]2[/]",
        sprite:         15,
        custo_base:     30000,
        level_max:      1,
        valor_base:     0,
        incremento:     2,
        soma_em:        "espacos_barriga"
    }),
    
    capacidade_slot: new cria_upgrade(
    {
        nome:           "Capacidade Digestiva I",
        descricao:      "Aumenta a [cor_lesma]capacidade dos slots[/] em [cor_valor]3[/]",
        sprite:         14,
        custo_base:     60,
        valor_base:     5,
        incremento:     3
    }),
    
    capacidade_slot2: new cria_upgrade(
    {
        nome:           "Capacidade Digestiva II",
        descricao:      "Aumenta a [cor_lesma]capacidade dos slots[/] em [cor_valor]8[/]",
        sprite:         14,
        custo_base:     1200,
        valor_base:     0,
        incremento:     8,
        soma_em:        "capacidade_slot"
    }),
    
    capacidade_slot3: new cria_upgrade(
    {
        nome:           "Capacidade Digestiva III",
        descricao:      "Aumenta a [cor_lesma]capacidade dos slots[/] em [cor_valor]20[/]",
        sprite:         14,
        custo_base:     30000,
        valor_base:     0,
        incremento:     20,
        soma_em:        "capacidade_slot"
    }),
    
    desbloqueia_especiais: new cria_upgrade(
    {
        nome:           "Minérios Especiais!",
        descricao:      "A Lesma transforma barras em [rainbow][wheel]Minérios Especiais[/]",
        sprite:         0,
        custo_base:     30000,
        level_max:      1,
        valor_base:     0,
        incremento:     1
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