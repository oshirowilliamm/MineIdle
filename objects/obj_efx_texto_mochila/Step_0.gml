//subindo
y += vspd;
vspd = lerp(vspd, 0, .1);

//pop
image_xscale = lerp(image_xscale, scale, .5);
image_yscale = image_xscale;

//sumindo
if (timer > 0)
{
    timer--;
}
else
{
    image_alpha = lerp(image_alpha, 0, .1);
    
    if (image_alpha <= .1) instance_destroy();
}