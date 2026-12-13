//constructor para fazer varias vezes no mesmo objeto
function efeito_escala() constructor 
{
    xscale = 1;
    yscale = 1;
    
    //squash
    static squash = function(_xscale = 1.5, _yscale = _xscale)
    {
        xscale = _xscale;
        yscale = _yscale;
    }
    
    //suave
    static atualiza = function(_xscale = 1.5, _yscale = _xscale, _qtd = .1)
    {
        xscale = lerp(xscale, _xscale, _qtd);
        yscale = lerp(yscale, _yscale, _qtd);
    }
    
    //retorna
    static retorna = function(_qtd = .1)
    {
        xscale = lerp(xscale, 1, _qtd);
        yscale = lerp(yscale, 1, _qtd);
    }
}