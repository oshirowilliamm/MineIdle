escala = new efeito_escala();
scribble_anim_wave(3, .1, .1);

//infos passadas do minerio
item       = noone;
categoria  = noone;
sprite     = noone;
minerio    = noone;

//controle do desenho
desenho = false;

//variaveis do desenho
y_minerio = y - 125;
y_efeito = y_minerio;
y_prato = y - 90;

//variaveis de efeito
valor_desenhado = 0;
cor_minerio = c_white;
escala_valor = 1;

//typists
typist_nome = scribble_typist().in(1, 5);




aplica_efeitos = function()
{
    escala.squash(1.2, 1.2);
    escala_valor = 1.8;
    cor_minerio = cor_positivo;
    y_minerio = y - 135;
}

retorna_efeitos = function()
{
    var _amt = .05;
    
    escala.retorna(_amt);
    cor_minerio = merge_colour(cor_minerio, c_white, _amt);
    escala_valor = lerp(escala_valor, 1, _amt);
    y_minerio = lerp(y_minerio, y - 125, _amt);
}

desenha_prato = function()
{
    //y descendo quando tiver um minerio em cima
    if (desenho)
    {
        y_prato = lerp(y_prato, y - 80, .1);
    }
    else
    {
        y_prato = lerp(y_prato, y - 90, .1);
    }
    
    draw_sprite_ext(spr_balanca_prato, 0, x + 1, y_prato, escala.xscale, escala.yscale, 0, c_white, 1);
}

preco_minerio = function()
{
    var _qtd = global.inventario_global[$ categoria][$item];
    var _valor = 0;
    
    //definindo o modo de venda
    if (global.modo_venda == "MAX")
    {
        _valor = minerio.get_valor() * _qtd;
    }
    else
    {
        _valor = minerio.get_valor() * min(_qtd, global.modo_venda);
    }
    
    //aplicando o valor no valor desenhado
    valor_desenhado = lerp(valor_desenhado, _valor, .2);
}

desenha_minerio = function()
{
    retorna_efeitos();
    
    //desenhando o minerio quando esta desenhado
    if (desenho)
    {
        var _xscale = 4 * escala.xscale;
        var _yscale = 4 * escala.yscale;
        
        //sombra
        draw_sprite_ext(spr_sombra, 0, x, y_prato - 5, 3, 1.2, 0, c_white, .25);
        
        //sprite do minerio
        //se n for especial
        if (categoria != "especiais")
        {
            draw_sprite_ext(sprite, minerio.sprite, x, y_efeito, _xscale, _yscale, 0, cor_minerio, 1);
        }
        //se for especial
        else
        {
            desenha_especial(sprite, minerio.sprite, x, y_efeito, _xscale, _yscale, cor_minerio, minerio.cor);
        }
        
        //nome
        var _nome = string("[wave]{0}[/]", minerio.nome);
        texto_scribble_ext(x, y_minerio - 60, _nome, 1.5,, 1, 1,,,, typist_nome);
        
        //valor
        preco_minerio();
    }
    else
    {
        //diminuindo o valor pra 0
        valor_desenhado = lerp(valor_desenhado, 0, .5);
    }
    
    //texto do valor
    var _texto = string("${0}", formata_numero(round(valor_desenhado)));
    texto_scribble(x, y_minerio + 95, _texto, escala_valor, escala_valor, 1, 1, c_white);
}