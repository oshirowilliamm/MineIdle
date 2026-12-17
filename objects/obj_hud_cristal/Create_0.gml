escala = 1.5;

cristal = "b1_cristal";

//posição do fundo
margem = 20;
width = 200;
height = 100;
x = margem;
y = 140 + margem;

//posição do minerio
x_sprite = x + 50;
x_cristal = x + width - margem - 10;
y_cristal = y + height / 2 - 7;

//efeito do texto
texto_desenhado = noone;
total_desenhado = 0;
cristal_desenhado = global.inventario_global.minerios[$ cristal] ?? 0;
cristal_anterior  = global.inventario_global.minerios[$ cristal] ?? 0;





efeitos = function()
{
    var _diferenca = global.inventario_global.minerios[$ cristal] - cristal_anterior;
    
    //se n diminuiu, n faz nada
    if (_diferenca >= 0) return;
    
    cristal_anterior = global.inventario_global.minerios[$ cristal];
    
    //posição do efeito
    var _x = x + width + margem;
    var _y = y + height - 15;
    
    //criando o efeito 
    if (!instance_exists(texto_desenhado))
    {
        texto_desenhado = instance_create_depth(_x, _y, depth, obj_efx_numero_somando);
        texto_desenhado.scale = escala;
        total_desenhado = 0;
    }   
    
    //aplicando a diferenca
    total_desenhado += _diferenca;
    
    //dados do efeito
    texto_desenhado.texto = "-" + formata_numero(abs(total_desenhado));
    texto_desenhado.cor   = cor_negativo;
    texto_desenhado.tempo = 60;
    texto_desenhado.timer = texto_desenhado.tempo;
    texto_desenhado.pop();
}

desenha_cristal = function()
{
    //se n foi descoberto, n mostra
    if (global.inventario_global.minerios[$ cristal] == undefined) return;
    
    efeitos();
    
    //efeito suave só quando o efeito sumir
    if (!instance_exists(texto_desenhado))
    {
        var _qtd = global.inventario_global.minerios[$ cristal];
        cristal_desenhado = lerp(cristal_desenhado, _qtd, .1);
    }
    
    //desenhando fundo
    draw_sprite_stretched(spr_caixa_gui, 0, x, y, width, height);
    
    //sprite de moeda
    var _scale = 2 * escala;
    var _frame = global.minerios[$ cristal].sprite;
    draw_sprite_ext(spr_minerios, _frame, x_sprite, y_cristal, _scale, _scale, 0, c_white, 1);
    
    //texto com formatação de moeda
    var _texto = string("{0}", formata_numero(cristal_desenhado));
    texto_scribble(x_cristal, y_cristal, _texto, escala, escala, 2, 1);   
}