//inventario da mochila
global.mochila = 
{
    peso_atual: 0,
    itens: [],
};

//funções da mochila
function item_peso(_item)
{
    var _peso = global.minerios[$ _item].peso - upgrade_valor("peso_itens");
    
    return max(_peso, 0);
}

function mochila_guarda(_item)
{
    //guardando o item
    array_push(global.mochila.itens, _item);
    
    //guardando o peso
    global.mochila.peso_atual += item_peso(_item);
}

function mochila_esvazia()
{
    global.mochila.itens = [];
    global.mochila.peso_atual = 0;
}

//inventario global (da vila)
global.inventario_global =
{
    minerios: {},
    refinados: {},
    especiais: {},
}

//ordem dos minerios no livros
global.paginas_livro = 
[
    ["b1_pedra", "b1_rocha1", "b1_rocha2", "b1_rocha3", "b1_cristal"],
]