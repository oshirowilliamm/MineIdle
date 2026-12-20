#macro USA_SAVE true

global.save_atual = 1;

function save_upgrade()
{
    var _lista = {};
    var _chaves = struct_get_names(global.upgrades);
    
    for (var i = 0; i < array_length(_chaves); i++) 
    {
    	var _nome = _chaves[i];
        
        //guardando o level do upgrade
        _lista[$ _nome] = global.upgrades[$ _nome].level_atual;
    }
    
    return _lista;
}

function save_picareta_comprada()
{
    var _lista = [];
    
    for (var i = 0; i < array_length(global.tipos_picareta); i++) 
    {
        //guardando as picaretas ja compradas
        array_push(_lista, global.tipos_picareta[i].comprada);
    }
    
    return _lista;
}

function save_inventario()
{
    //pegando a copia do inventario pra n mexer na original
    var _inventario = json_parse(json_stringify(global.inventario_global));
    
    //salvando os minerios refinados que estão no chão
    with (obj_drop_refinado) 
    {
        //salvando o minerio na copia do inventario
    	_inventario[$ categoria][$ tipo_item] ??= 0;
    	_inventario[$ categoria][$ tipo_item]++;
        
    }
    
    return _inventario;
}

function load_upgrade(_struct)
{
    var _chaves = struct_get_names(global.upgrades);
    
    for (var i = 0; i < array_length(_chaves); i++)
    {
    	var _nome = _chaves[i];
        
        //pegando o level dos upgrades do save
        global.upgrades[$ _nome].level_atual = _struct.upgrades[$ _nome] ?? 0;
    }
}

function load_picareta_comprada(_struct)
{
    for (var i = 0; i < array_length(_struct.picaretas); i++) 
    {
        //pegando as picaretas compradas do save
        global.tipos_picareta[i].comprada = _struct.picaretas[i];
    }
}

function load_fila_lesma(_struct)
{
    global.fila_lesma = _struct.fila_lesma;
    
    //garantindo que o qtd visual fique certo
    for (var i = 0; i < array_length(global.fila_lesma); i++) 
    {
    	var _slot = global.fila_lesma[i];
        
        _slot.qtd_visual = _slot.qtd;
    }
}

function guarda_dados()
{
    //struct dos meus dados
    var _struct =
    {
        moeda:          global.dados.moeda,
        upgrades:       save_upgrade(),
        inventario:     save_inventario(),
        nivel_picareta: global.nivel_picareta,
        picaretas:      save_picareta_comprada(),
        run:            global.dados.run_atual,
        fila_lesma:     global.fila_lesma,
    };
    
    return _struct;
}

function aplica_dados(_struct)
{
    //passando as infos para as variaveis globais
    global.dados.moeda          = _struct.moeda;
    load_upgrade                (_struct);
    global.inventario_global    = _struct.inventario;
    global.nivel_picareta       = _struct.nivel_picareta;
    load_picareta_comprada      (_struct);
    global.picareta             = global.tipos_picareta[global.nivel_picareta];
    global.dados.run_atual      = _struct.run;
    load_fila_lesma             (_struct);
}

//função para salvar o jogo
function save_game()
{
    if (!USA_SAVE) return;
    
    //convertendo a struct em string 
    var _data = json_stringify(guarda_dados());
    
    //criando o buffer
    var _buff = buffer_create(0, buffer_grow, 1);
    
    //colocando o texto dentro do buffer
    buffer_write(_buff, buffer_string, _data);
    
    //salvando o buffer
    buffer_save(_buff, string("Save{0}.json", global.save_atual));
    
    //deletando o buffer dps de ter usado ele
    buffer_delete(_buff);
}

//função para carregar o jogo
function load_game()
{
    if (!USA_SAVE) return;
    
    //carregando o buffer
    var _arquivo = string("Save{0}.json", global.save_atual);
    var _buff = buffer_load(_arquivo);
    
    //se eu consegui carregar o arquivo
    if (_buff == -1) return;
    
    //convertendo o arquivo pra texto
    var _string = buffer_read(_buff, buffer_string);
    
    //convertendo o json pra struct
    var _struct = json_parse(_string);
    
    aplica_dados(_struct);
    
    //deletando o buffer dps de ter usado ele
    buffer_delete(_buff);
}

//salva save por cima
function new_game()
{
    //zerando os dados do jogo
    aplica_dados(json_parse(global.jogo_zerado));
    global.dados.stamina_atual = global.stamina_max;
    
    //garatindo que a mochila fique vazia
    mochila_esvazia();
    
    //tirando os minerios refinados do chao
    with (obj_drop_refinado) instance_destroy();
    
    //salvando os dados do jogo zerado
    save_game();
}
