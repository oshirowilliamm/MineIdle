//variaveis da digestão
tempo_digestao = 0;
timer_digestao = 0;
indice_digestao = -1;
avisou = false;




//coloca o minerio na fila
entra_fila = function(_item, _sprite, _index)
{
    //verificando se ja tem slots disponiveis
    for (var i = 0; i < array_length(global.fila_lesma); i++)
    {
        var _slot = global.fila_lesma[i];
        
        //se o item desse slot for o mesmo e ta antes do limite, soma o qtd
        if (_slot.item == _item && _slot.qtd < upgrade_valor("capacidade_slot"))
        {
            _slot.qtd++;
            return;
        }
    }
    
    //criando o slot se ele n foi criado
    if (array_length(global.fila_lesma) < upgrade_valor("espacos_barriga"))
    {
        //colocando as infos no slot
        var _struct = 
        {
            item: _item,
            sprite: _sprite,
            index: _index,
            qtd: 1,
            qtd_visual: 0
        }
        
        //colocando o slot na fila
        array_push(global.fila_lesma, _struct);
    }
}

//se chegou na boca, ativa o visual
chegou_boca = function(_item)
{
    for (var i = 0; i < array_length(global.fila_lesma); i++)
    {
        var _slot = global.fila_lesma[i];
        
        //pegando o slot do item
        if (_slot.item == _item)
        {
            //aplicando o qtd visual
            if (_slot.qtd_visual < _slot.qtd)
            {
                _slot.qtd_visual++;
                return;
            }
        }
    }
}

//avisa se o slot esta lotado ou não
tem_espaco = function(_item)
{
    for (var i = 0; i < array_length(global.fila_lesma); i++)
    {
        var _slot = global.fila_lesma[i];
        
        //se o slot do item da existe e caber, retorna true
        if (_slot.item == _item && _slot.qtd < upgrade_valor("capacidade_slot"))
        {
            return true;
        }
    }
    
    //se tem mais um slot sobrando, retorna true
    if (array_length(global.fila_lesma) < upgrade_valor("espacos_barriga"))
    {
        return true;
    }
    else
    {
        return false;
    }
}

//dropa o item refinado
cagar = function(_item)
{
    var _tipo, _categoria, _sprite;
    
    //definindo se for refinado
    if (string_pos("_refinado", _item) == 0)
    {
        _tipo = _item + "_refinado";
        _categoria = "refinados";
        _sprite = spr_refinados;
    }
    //definindo se for especial
    else
    {
        _tipo = string_replace(_item, "_refinado", "") + "_especial";
        _categoria = "especiais";
        _sprite = spr_refinados;
    }
    
    //infos do drop
    var _struct = {tipo: _tipo, index: global.minerios[$ _tipo].sprite, categoria: _categoria, sprite_index: _sprite};
    
    //criando o drop
    var _x = x + random_range(23, 29);
    var _y = y + random_range(32, 38);
    
    instance_create_depth(_x, _y, -(y + 35), obj_drop_refinado, _struct);
}

//digestao do minerio
digerindo = function()
{
    indice_digestao = -1;
    
    //pegando o slot que ja tenha chegado na boca
    for (var i = 0; i < array_length(global.fila_lesma); i++)
    {
        var _slot = global.fila_lesma[i];
        
        if (_slot.qtd_visual > 0)
        {
            indice_digestao = i;
            break;
        }
    }
    
    //se o item ainda não chegou no slot, reseta o timer
    if (indice_digestao <= -1)
    {
        timer_digestao = 0;
        return;
    }
    
    //slot que ta sendo digerido
    var _slot = global.fila_lesma[indice_digestao];
    
    //pegando o tempo de digestão
    var _tempo_minerio = global.minerios[$ _slot.item].tempo_refina;
    var _velocidade_upgrade = 1 + upgrade_valor("velocidade_digestao") / 100;
    tempo_digestao = _tempo_minerio / _velocidade_upgrade;
    
    //contando o tempo
    timer_digestao++;
    
    //lesma cagando
    if (!avisou && timer_digestao >= tempo_digestao - 20)
    {
        with (obj_lesma) 
        {
            estado = cagando;
            image_index = 0;
        }
        
        avisou = true;
    }
    
    //quando o terminar de digerir
    if (timer_digestao >= tempo_digestao)
    {
        //chamando o cagar
        cagar(_slot.item);
        
        //tirando qtd
        _slot.qtd--;
        _slot.qtd_visual--;
        
        //tirando o slot se zerar
        if (_slot.qtd <= 0)
        {
            array_delete(global.fila_lesma, indice_digestao, 1);
        } 
        
        //zerando timer
        timer_digestao = 0;
        avisou = false;
    }
}