frame++;

//y fica flutuando
y_mochila = display_get_gui_height() - 120 + sin(current_time / 300) * 3;

//atualizando o texto desenhado
texto_desenhado = lerp(texto_desenhado, peso_atual, .1);

//se tiver cheio, mostra o texto do player
avisa_cheia();

//retorna efeito
escala.retorna();