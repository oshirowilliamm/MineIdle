//tipos de picaretas
global.tipos_picareta =
[
    {
        nome: "Picareta Inicial", 
        dano: 10, 
        cooldown: 36, 
        largura: 1,
        profundidade: 1,
        
        preco: 0, 
        minerio: "b1_pedra",
        comprada: true
    },
    
    {
        nome: "Picareta de Malacuru", 
        dano: 20, 
        cooldown: 46, 
        largura: 2,
        profundidade: 1,
        
        preco: 20, 
        minerio: "b1_rocha2",
        comprada: false
    },
    
    {
        nome: "Picareta de Sapônix", 
        dano: 35, 
        cooldown: 56, 
        largura: 3,
        profundidade: 1,
        
        preco: 30, 
        minerio: "b1_rocha2_refinado",
        comprada: false
    },
]

//picareta atual
global.nivel_picareta = 0;
global.picareta = global.tipos_picareta[global.nivel_picareta];


//funções da picareta
function picareta_critico()
{
    return random(100) < upgrade_valor("chance_critico");
}

function picareta_dano(_critico, _stamina = true)
{
    //calculando o dano
    var _dano = global.picareta.dano * (1 + upgrade_valor("dano_picareta") / 100);
    
    //se tiver stamina dano, recalcula o dano
    if (_stamina)
    {
        var _stamina_max = global.stamina_max * (1 + upgrade_valor("stamina") / 100);
        if (global.dados.stamina_atual <= _stamina_max * .2)
        {
            _dano *= (1 + upgrade_valor("stamina_dano") / 100);
        }
    }
    
    //se tiver critico, recalcula o dano
    if (_critico)
    {
        _dano *= upgrade_valor("dano_critico");
        
        //calculando porcentagem do critico_stamina
        if (random(100) < upgrade_valor("critico_stamina"))
        {
            //chamando o metodo da stamina
            obj_hud_stamina.recupera_stamina();
        }
    }
    
    return ceil(_dano);
}

function picareta_cooldown()
{
    var _cooldown = global.picareta.cooldown * (1 - upgrade_valor("velocidade_picareta") / 100);
    
    return max(_cooldown, 10);
}

function picareta_preco(_picareta)
{
    return _picareta.preco - upgrade_valor("valor_picareta");
}









