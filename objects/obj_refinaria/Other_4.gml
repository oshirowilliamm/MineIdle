//garatindo que os minerios voando nao se destruam na troca de room
for (var i = 0; i < array_length(fila); i++)
{
    var _slot = fila[i];
    
    _slot.qtd_visual = _slot.qtd;
}