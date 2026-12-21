global.shake_x = 0;
global.shake_y = 0;

function screenshake(_shake)
{
    //se n existe, cria
    if (!instance_exists(obj_screenshake))
    {
        instance_create_depth(0, 0, -9999, obj_screenshake);
    }
    
    //colocando o valor do shake
    with (obj_screenshake) 
    {
    	if (_shake > shake)
        {
            shake = _shake;
        }
    }
}