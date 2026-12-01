//tipos de picaretas
global.tipos_picareta =
[
    {nome: "Picareta de Pedra", dano: 10, cooldown: 30, preco: 0, comprada: true},
    {nome: "Picareta de Ametilita", dano: 20, cooldown: 25, preco: 100, comprada: false},
    {nome: "Picareta de Malacuru", dano: 40, cooldown: 22, preco: 1000, comprada: false},
    {nome: "Picareta de Pererita", dano: 80, cooldown: 20, preco: 5000, comprada: false},
    {nome: "Picareta de Diarã", dano: 120, cooldown: 18, preco: 10000, comprada: false},
]

//picareta atual
global.nivel_picareta = 0;
global.picareta = global.tipos_picareta[global.nivel_picareta];