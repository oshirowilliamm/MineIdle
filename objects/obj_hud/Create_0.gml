//criando as huds
//na mina
if (array_contains(global.rooms_mina, room))
{
    instance_create_layer(0, 0, "HUD", obj_hud_stamina);
    instance_create_layer(0, 0, "HUD", obj_hud_mochila);
    
    //so cria com o upgrade
    if (upgrade_valor("botao_voltar") > 0)
    {
        instance_create_layer(0, 0, "HUD", obj_hud_botao_vila);
    }
}
//nos upgrades
else if (room == rm_upgrade)
{
    instance_create_layer(0, 0, "HUD", obj_hud_moeda);
    instance_create_layer(0, 0, "HUD", obj_hud_cristal);
}
//na vila
else
{
    instance_create_layer(0, 0, "HUD", obj_hud_moeda);
}