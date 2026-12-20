player_spawn_posicao();
atualiza_colisao();
if (room == rm_vila) descarrega_mochila();

//se a mina reiniciar
if (reiniciando)
{
    descarrega_mochila();
    
    global.dados.stamina_atual = global.stamina_max * (1 + upgrade_valor("stamina") / 100);
    global.tempo_run = 0;
    global.coluna_run = 0;
    
    reiniciando = false;
}

save_game();