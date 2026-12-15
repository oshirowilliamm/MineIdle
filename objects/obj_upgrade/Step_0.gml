EM_DESCOBRINDO

checa_estado();
atualiza_cor();
selecao(); 
efeito_cascata();

//garatindo a cor do info
with (info) cor = other.cor;

alpha_brilho = lerp(alpha_brilho, 0, .1);