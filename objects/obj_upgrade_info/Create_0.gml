//efeitos
escala_efeito = new efeito_escala();

dados = dados_upgrade;
escala = global.escala_hud;
escala_txt = 2;

//configurações da caixa
margem = 20;
caixa_width = 0;
caixa_height = 0;
desc_height = 0;
wrap = 0;

//posições
x_caixa = 0;
y_caixa = 0;
x_geral = 0;
y_geral = 0;

//variaveis de typist
typist_nome = scribble_typist().in(1, 5);
typist_desc = scribble_typist().in(.7, 5);
typist_valor = scribble_typist().in(.5, 5);
typist_custo = scribble_typist().in(1, 5);
typist_level = scribble_typist().in(1, 5);

//efeitos
alpha = 0;
escala_efeito.xscale = .5;
escala_efeito.yscale = .5;
destroi = false;
desenha = true;




efeito_inicia = function()
{
    if (destroi) return;
    
    y = lerp(y, ystart - 30, .3);
    alpha = lerp(alpha, 1, .08);
    
    escala_efeito.atualiza(1, 1, .2);
}

efeito_destroi = function()
{
    if (!destroi) return;
    
    y = lerp(y, ystart, .3);
    alpha = lerp(alpha, 0, .15);
    
    escala_efeito.atualiza(0, 0, .2);
    
    if (escala_efeito.xscale <= .1) instance_destroy();
}



calcula_config_caixa = function()
{
    var _gui = room_to_gui(x, y);
    x_geral = _gui.x;
    y_geral = _gui.y;
    
    var _w = 600;
    
    //espaço que a descrição vai ocupar
    wrap = _w - ((margem + 10) * 2);
    desc_height = scribble(string(dados.descricao))
        .starting_format("fnt_pixel_outline", c_white)
        .scale(escala_txt)
        .wrap(wrap)
        .get_height();
    
    //calculando a altura da caixa
    var _espacos_fixos = 260;
    var _h = _espacos_fixos + desc_height;
    
    //aplicando o efeito de escala
    caixa_width = _w * escala_efeito.xscale;
    caixa_height = _h * escala_efeito.yscale;
    
    //definindo a posição da caixa
    x_caixa = x_geral - (caixa_width / 2);
    y_caixa = y_geral - caixa_height;
}

desenha_fundo = function()
{
    draw_set_alpha(alpha);
    
    //fundo
    draw_sprite_stretched(spr_caixa_upgrade, 0, x_caixa, y_caixa, caixa_width, caixa_height); 
    
    //seta
    var _xscale = escala * escala_efeito.xscale;
    var _yscale = escala * escala_efeito.yscale; 
    draw_sprite_ext(spr_caixa_upgrade_seta, 0, x_geral, y_geral, _xscale, _yscale, 0, c_white, alpha); 
    
    draw_set_alpha(1);
}



desenha_nome = function(_x, _y)
{
    scribble_anim_wave(2, .5, .05);
    
    var _xscale = (escala_txt * escala_efeito.xscale) * 1.5;
    var _yscale = (escala_txt * escala_efeito.yscale) * 1.5;
    
    //nome
    var _nome = string("[rainbow][wave]{0}[/]", dados.nome);
    
    texto_scribble_ext(_x, _y, _nome, _xscale, _yscale, 1, 1,, alpha,, typist_nome);
}

desenha_descricao = function(_x, _y)
{
    var _xscale = escala_txt * escala_efeito.xscale;
    var _yscale = escala_txt * escala_efeito.yscale;
    
    //descricao
    var _desc = string(dados.descricao);
    
    //distancia do wrap
    texto_scribble_ext(_x, _y, _desc, _xscale, _yscale, 1,,, alpha,, typist_desc, wrap);
}

desenha_valor = function(_x, _y)
{
    var _xscale = escala_txt - .5 * escala_efeito.xscale;
    var _yscale = escala_txt - .5 * escala_efeito.yscale;
    
    //pegando o sufixo se tiver
    var _sufixo = dados.sufixo;
    
    //pegando o valor atual e o prox
    var _alvo = dados.soma_em == "" ? id_upgrade : dados.soma_em;
    var _total = upgrade_valor(_alvo);
    
    var _valor_atual = string(_total) + _sufixo;
    var _prox_valor  = string(_total + dados.incremento) + _sufixo;
    
    //setando o valor de acordo com o level
    var _valor = (dados.level_atual >= dados.level_max)
        ? string("[delay, 500][c_ltgray]{0} -> [/][cor_upgrade_compra]MAX[/]", _valor_atual)
        : string("[delay, 500][c_ltgray]{0} -> [/][cor_upgrade_compra]{1}[/]", _valor_atual, _prox_valor); 
    
    texto_scribble_ext(_x, _y, _valor, _xscale, _yscale, 1, 1,, alpha,, typist_valor);
}

desenha_fundo_custo = function(_y)
{
    //cor do fundo
    var _cor = #46467F;
    
    //posição do fundo
    var _x1 = x_caixa + margem * escala_efeito.xscale;
    var _x2 = x_caixa + caixa_width - margem * escala_efeito.xscale;
    var _y2 = y_caixa + caixa_height - 45 * escala_efeito.yscale;
    
    //aplicando efeito do alpha
    draw_set_alpha(alpha)
    draw_rectangle_colour(_x1, _y, _x2, _y2, _cor, _cor, _cor, _cor, 0);
    draw_set_alpha(1)
}

desenha_level = function(_x, _y)
{
    var _xscale = escala * escala_efeito.xscale;
    var _yscale = escala * escala_efeito.yscale;
    var _txt_xscale = escala_txt * escala_efeito.xscale;
    var _txt_yscale = escala_txt * escala_efeito.yscale;
    
    //sprite da caixa do level
    draw_sprite_ext(spr_caixa_upgrade_level, 0, _x, _y, _xscale, _yscale, 0, c_white, alpha);
    
    var _level = string("[cor_upgrade_max]Lv. {0}/{1}[/]", dados.level_atual, dados.level_max);
    
    texto_scribble_ext(_x, _y, _level, _txt_xscale, _txt_yscale, 1, 1,, alpha,, typist_level);
}

desenha_custo = function(_x, _y)
{
    var _xscale = escala_txt * escala_efeito.xscale;
    var _yscale = escala_txt * escala_efeito.yscale;
    
    //se for de graça
    if (dados.custo_base == 0)
    {
        var _texto = "[wave][cor_upgrade_compra]Grátis![/]";
        texto_scribble_ext(_x, _y, _texto, _xscale, _yscale, 1, 1,, alpha,, typist_custo);
        
        return;
    }
    
    //se está no level maximo
    if (dados.level_atual >= dados.level_max)
    {
        //desenhando MAX
        var _texto = "[cor_upgrade_compra]MAX![/]";
        texto_scribble_ext(_x, _y, _texto, _xscale, _yscale, 1, 1,, alpha,, typist_custo);
    }
    //se n esta no level maximo
    else
    {
        var _sprite = "[scale, 3][spr_moeda, 0][scale, 1]";
        
        //pegando a cor de acordo com o dinheiro q tenho
        var _custo = formata_numero(dados.get_custo());
        var _texto = (global.dados.moeda >= dados.get_custo())
            ? string("{1} [cor_upgrade_compra]${0}", _custo, _sprite)
            : string("{1} [cor_upgrade_bloqueado]${0}", _custo, _sprite);
        
        //texto do custo
        texto_scribble_ext(_x, _y, _texto, _xscale, _yscale, 1, 1,, alpha,, typist_custo);
    }
}

desenha_conteudo = function()
{
    //y dos desenhos
    var _yy = y_caixa;
    
    //nome
    desenha_nome(x_geral, _yy);
    _yy += 40 * escala_efeito.yscale;
    
    //descricao
    desenha_descricao(x_geral, _yy);
    _yy += (desc_height + 30) * escala_efeito.yscale;
    
    //valor
    desenha_valor(x_geral, _yy);
    _yy += 40 * escala_efeito.yscale;
    
    //fundo do custo
    desenha_fundo_custo(_yy);
    
    //level
    desenha_level(x_geral, _yy);
    _yy += 60 * escala_efeito.yscale;
    
    //custo
    desenha_custo(x_geral, _yy)
}



desenho = function()
{
    calcula_config_caixa();
    desenha_fundo();
    desenha_conteudo();
}