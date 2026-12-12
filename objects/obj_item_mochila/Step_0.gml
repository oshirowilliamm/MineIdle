//aplicando velocidade
vspd += grav;
y += vspd;

//aplicando rotação
image_angle += angle;

//chegando no destino
if (y >= y_dest)
{
    with (obj_hud_mochila) 
    {
        //atualizando o peso da mochila
        peso_atual += other.peso;
        
    	//efeito
        escala.squash(1.5, .5);
        
        //efeito de texto voador
        var _txt = instance_create_depth(0, 0, -9999, obj_texto_voador, {xx: x_mochila, yy: y_mochila});
        _txt.texto = "[wave]+" + string(other.peso) + "kg[/]";
    }
    
    instance_destroy();
}