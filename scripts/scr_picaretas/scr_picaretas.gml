//tipos de picaretas
global.tipos_picareta =
[
    {
        nome: "Picareta de Pedra", 
        dano: 10, 
        cooldown: 28, 
        largura: 1,
        profundidade: 1,
        
        preco: 0, 
        minerio: "b1_pedra",
        comprada: true
    },
    
    {
        nome: "Picareta de Ametilita", 
        dano: 20, 
        cooldown: 26, 
        largura: 2,
        profundidade: 1,
        
        preco: 15, 
        minerio: "b1_rocha1_refinado",
        comprada: false
    },
    
    {
        nome: "Picareta de Malacuru", 
        dano: 35, 
        cooldown: 23, 
        largura: 3,
        profundidade: 1,
        
        preco: 30, 
        minerio: "b1_rocha2_refinado",
        comprada: false
    },
    
    {
        nome: "Picareta de Diarã", 
        dano: 60, 
        cooldown: 20, 
        largura: 2,
        profundidade: 2,
        
        preco: 10, 
        minerio: "b1_cristal_refinado",
        comprada: false
    },
]

//picareta atual
global.nivel_picareta = 0;
global.picareta = global.tipos_picareta[global.nivel_picareta];