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
        var _x = x_mochila + 120;
        var _y = y_mochila + 30;
        
        if (other.peso > 0)
        {
            //se n tem texto, cria um novo
            if (!instance_exists(texto_voador))
            {
                texto_voador = instance_create_depth(_x, _y, -9999, obj_efx_numero_somando);
                texto_voador.scale = 2;
                peso_voador  = 0;
            }
            
            //aplicando texto e efeito
            peso_voador += other.peso;
            var _casas = frac(peso_voador) == 0 ? 0 : 1;
            texto_voador.texto = string("[wave]+{0}kg[/]", string_format(peso_voador, 1, _casas));
            texto_voador.reinicia(_x, _y);
        }
        
        //som
        var _sons = choose(snd_item_mochila0, snd_item_mochila1);
        toca_som(_sons, .1);
    }
    
    instance_destroy();
}