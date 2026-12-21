//tremendo
if (shake > 0.2)
{
    var _x = random_range(shake, -shake);
    var _y = random_range(shake, -shake);
    
    global.shake_x = _x;
    global.shake_y = _y;
}
else
{
    //resetando a tela
    shake = 0;
    global.shake_x = 0;
    global.shake_y = 0;
}

//parando de tremer
shake = lerp(shake, 0, .1);