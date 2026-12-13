//garatindo que os minerios voando nao se destruam na troca de room
for (var i = 0; i < array_length(global.fila_lesma); i++)
{
    var _slot = global.fila_lesma[i];
    
    _slot.qtd_visual = _slot.qtd;
}