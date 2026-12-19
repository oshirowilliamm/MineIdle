function carrega_textos(_arquivo)
{
    var _grid = load_csv(_arquivo);
    var _textos = {};
    
    //cada coluna depois da primeira é um idioma
    for (var i = 1; i < ds_grid_width(_grid); i++)
    {
        var _tabela = {};
        
        //cada linha depois da primeira é um texto
        for (var j = 1; j < ds_grid_height(_grid); j++)
        {
            _tabela[$ _grid[# 0, j]] = _grid[# i, j];
        }
        
        _textos[$ _grid[# i, 0]] = _tabela;
    }
    
    ds_grid_destroy(_grid);
    return _textos;
}

function txt(_chave)
{
    var _tabela = global.textos[$ global.idioma];
    return _tabela[$ _chave] ?? _chave;
}

global.idioma = "pt";
global.textos = carrega_textos("textos.csv");