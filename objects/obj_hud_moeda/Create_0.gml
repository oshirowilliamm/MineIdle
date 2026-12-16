escala = new efeito_escala();

//posição do fundo
margem = 20;
width = 220;
height = 120;
x = margem;
y = margem;

//posição da moeda
x_sprite = x + 50;
x_moeda = x + width - margem - 10;
y_moeda = y + height / 2 - 7;
xscale = 1.5 * escala.xscale;
yscale = 1.5 * escala.yscale;

//efeito do texto
texto_desenhado = noone;
total_desenhado = 0;
dinheiro_desenhada = global.dados.moeda;
dinheiro_anterior = global.dados.moeda;





player_desmaio = function()
{
    if (!instance_exists(obj_player)) return;
    
    //se o player estiver desmaiando, tira a hud
    if (obj_player.estado == obj_player.estado_desmaio)
    {
        return true;
    }
    
    return false;
}

efeitos = function()
{
    var _diferenca = global.dados.moeda - dinheiro_anterior;
    
    //se n mudou, n faz nada
    if (_diferenca == 0) return;
    
    dinheiro_anterior = global.dados.moeda;
    
    //posição do efeito
    var _x = x + width + margem;
    var _y = y + height - 25;
    
    //criando o efeito 
    if (!instance_exists(texto_desenhado))
    {
        texto_desenhado = instance_create_depth(_x, _y, depth, obj_efx_numero_somando);
        texto_desenhado.scale = 1.5;
        total_desenhado = 0;
    }   
    
    //zerando o total se mudar o sinal
    if (sign(_diferenca) != sign(total_desenhado)) total_desenhado = 0;
    
    //aplicando a diferenca
    total_desenhado += _diferenca;
    
    //sinal e cor
    var _sinal = total_desenhado > 0 ? "+" : "-";
    var _cor   = total_desenhado > 0 ? cor_positivo : cor_negativo;
    
    //dados do efeito
    texto_desenhado.texto = _sinal + formata_numero(abs(total_desenhado));
    texto_desenhado.cor   = _cor;
    texto_desenhado.tempo = 60;
    texto_desenhado.timer = texto_desenhado.tempo;
    texto_desenhado.pop();
}

desenha_moeda = function()
{
    if (array_contains(global.rooms_mina, room)) return;
    
    //efeitos
    efeitos();
    
    //desenhando fundo
    draw_sprite_stretched(spr_caixa_gui, 0, x, y, width, height);
    
    //efeito suave só quando o efeito sumir
    if (!instance_exists(texto_desenhado))
    {
        dinheiro_desenhada = lerp(dinheiro_desenhada, global.dados.moeda, .05);
    }
    
    //sprite de moeda
    draw_sprite_ext(spr_moeda, 0, x_sprite, y_moeda - 2, 2 * xscale, 2 * yscale, 0, c_white, 1);
    
    //texto com formatação de moeda
    var _texto = string("${0}", formata_numero(dinheiro_desenhada));
    texto_scribble(x_moeda, y_moeda, _texto, xscale, yscale, 2, 1);
}