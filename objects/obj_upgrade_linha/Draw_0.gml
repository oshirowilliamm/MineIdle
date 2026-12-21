EM_DESCOBRINDO

with (obj_upgrade) 
{
	//se o pai foi compra
    if (dados.level_atual <= 0) continue;
    
    for (var i = 0; i < array_length(filhos); i++) 
    {
    	var _filho = filhos[i];
        
        if (!_filho.pais_comprados()) continue;
        
        other.desenha_linha(id, _filho);
    }
}