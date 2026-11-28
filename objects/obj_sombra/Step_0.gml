if (instance_exists(dono))
{
    x = dono.x;
    y = dono.y;
    visible = dono.visible;
    
    //mescla o depth qnd tiver na vila
    if (room == rm_vila)
    {
        depth = dono.depth + 1;
    }
    else
    {
        depth = 1;
    }
}
else
{
    instance_destroy();
}