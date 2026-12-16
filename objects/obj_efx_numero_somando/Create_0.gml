escala = new efeito_escala();

//posição meio aleatoria
x += random_range(-5, 5);
y += random_range(-5, 5);

//começa pequeno
image_xscale = 0;
image_yscale = 0;

//variaveis de visual
scale = 1;
vspd  = -4;
tempo = 30;
timer = tempo;

//texto
texto = "";
cor = c_white;




reinicia = function(_x, _y)
{
    //posição
    x = _x;
    y = _y;
    
    //efeito
    vspd = -5;
    timer = tempo;
    image_alpha  = 1;
    image_xscale = scale * 1.4;
    image_yscale = image_xscale;
}

pop = function()
{
    timer = tempo;
    image_alpha  = 1;
    image_xscale = scale * 1.4;
    image_yscale = image_xscale;
}