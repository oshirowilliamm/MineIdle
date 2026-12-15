EM_TRANSICAO

//se mudou level ou moeda, refaz os textos
if (ultimo_level != dados.level_atual || ultima_moeda != global.dados.moeda)
{
    monta_textos();
}

//configuração da caixa
configs_caixa();

//efeitos
efeito_inicia();
efeito_destroi();

alpha_brilho = lerp(alpha_brilho, 0, .1);