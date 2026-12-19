scribble_anim_wave(2, .5, .05);

//efeitos de escala
escala_efeito = new efeito_escala();
escala_efeito.xscale = .5;
escala_efeito.yscale = .5;

//efeitos de brilho
alpha_brilho = 0;

//efeitos de alpha
alpha = 0;
alpha_desc = 0;

//efeitos de y
y_dest = 40;
destroi = false;


//dados
dados = dados_upgrade;
escala = global.escala_hud;
escala_txt = 2;

//posições
x_caixa = 0;
y_caixa = 0;
x_geral = 0;
y_geral = 0;

//configurações da caixa
margem          = 20;
caixa_w         = 650;
caixa_h         = 260;
caixa_width     = 0;
caixa_height    = 0;

//textos
texto_nome  = noone;
texto_desc  = noone;
texto_valor = noone;
texto_level = noone;
texto_custo = noone;

//espacos entre os textos
espaco_nome     = 40;
espaco_desc     = 30;
espaco_valor    = 40;
espaco_level    = 60;
espaco_fundo_custo = 45;

//wrap do texto
wrap = caixa_w - ((margem + 10) * 2);

//altura da descrição
desc_height = scribble(txt(dados.descricao))
    .starting_format("fnt_pixel_outline", c_white)
    .scale(escala_txt)
    .wrap(wrap)
    .get_height();

//guardando o level e moeda
ultimo_level = -1;
ultima_moeda = -1;



//configs iniciais
configs_caixa = function()
{
    //pegando a posição
    var _gui = room_to_gui(x, y);
    x_geral = _gui.x;
    y_geral = _gui.y;
    
    //aplicando o efeito de escala
    caixa_width = caixa_w * escala_efeito.xscale;
    caixa_height = (caixa_h + desc_height) * escala_efeito.yscale;
    
    //definindo a posição da caixa
    x_caixa = x_geral - (caixa_width / 2);
    y_caixa = y_geral - caixa_height;
}

monta_textos = function()
{
    ultimo_level = dados.level_atual;
    ultima_moeda = global.dados.moeda;
    var _max = dados.level_atual >= dados.level_max;
    
    //valor atual e proximo
    var _alvo  = dados.soma_em == "" ? id_upgrade : dados.soma_em;
    var _total = upgrade_valor(_alvo);
    var _atual = string(_total) + dados.sufixo;
    var _prox  = string(_total + dados.incremento) + dados.sufixo;
    
    //setando o valor de acordo com o level
    texto_valor = _max
        ? string("[delay, 500][c_ltgray]{0} -> [/][cor_upgrade_compra]MAX[/]", _atual)
        : string("[delay, 500][c_ltgray]{0} -> [/][cor_upgrade_compra]{1}[/]", _atual, _prox);
    
    //level
    texto_level = string("[cor_upgrade_max]{0} / {1}[/]", dados.level_atual, dados.level_max);
    
    //custo
    if (dados.custo_base == 0 && dados.custo_cristal == 0) //gratuito
    {
        texto_custo = "[wave][cor_upgrade_compra]Grátis![/]";
    }
    else if (_max) //maximo
    {
        texto_custo = "[cor_upgrade_compra]MAX![/]";
    }
    else //pode comprar ou não
    {
        var _custo, _texto, _cor, _sprite, _frame;
        
        //dados da moeda
        if (dados.cristal == "")
        {
            _custo  = dados.get_custo();
            _texto  = "$" + formata_numero(_custo);
            _cor    = global.dados.moeda >= _custo ? "cor_upgrade_compra" : "cor_upgrade_bloqueado";
            _sprite = sprite_get_name(spr_moeda);
            _frame  = 0; 
        }
        //dados do cristal
        else
        {
            _custo  = dados.get_custo_cristal();
            _texto  = formata_numero(_custo);
            _cor    = dados.tem_cristal() ? "cor_upgrade_compra" : "cor_upgrade_bloqueado";
            _sprite = sprite_get_name(spr_minerios);
            _frame  = global.minerios[$ dados.cristal].sprite; 
        }
        
        texto_custo = string("[scale, 2][{2}, {3}][scale, 1] [{0}]{1}", _cor, _texto, _sprite, _frame);
    }
}

//efeitos
efeito_inicia = function()
{
    if (destroi) return;
    
    y = lerp(y, ystart - y_dest, .2);
    alpha = lerp(alpha, 1, .08);
    alpha_desc = lerp(alpha_desc, 1, .08);
    
    escala_efeito.atualiza(1, 1, .2);
}

efeito_destroi = function()
{
    if (!destroi) return;
    
    y = lerp(y, ystart, .3);
    alpha = lerp(alpha, 0, .15);
    alpha_desc = lerp(alpha_desc, 0, .5);
    
    escala_efeito.atualiza(0, 0, .2);
    
    //destruindo
    if (escala_efeito.xscale <= .1) instance_destroy();
}

efeito_compra = function()
{
    escala_efeito.squash(.5);
    alpha_brilho = .6;
}

//desenhando a caixa do upgrade
desenha_caixa = function()
{
    draw_sprite_stretched_ext(spr_caixa_upgrade, 0, x_caixa, y_caixa, caixa_width, caixa_height, cor, alpha);
}

desenha_caixa_brilha = function()
{
    if (alpha_brilho > .1)
    {
        shader_set(sh_muda_cor);
        draw_sprite_stretched_ext(spr_caixa_upgrade, 0, x_caixa, y_caixa, caixa_width, caixa_height, c_white, alpha_brilho);
        shader_reset();
    }
}

//desenhando o textos 
desenha_nome = function(_x, _y)
{
    var _xscale = (escala_txt * escala_efeito.xscale) * 1.5;
    var _yscale = (escala_txt * escala_efeito.yscale) * 1.5;
    var _texto  = string("[rainbow][wave]{0}[/]", txt(dados.nome));
    
    texto_scribble(_x, _y, _texto, _xscale, _yscale, 1, 1,, alpha);
}

desenha_descricao = function(_x, _y)
{
    var _xscale = escala_txt;
    var _yscale = escala_txt;
    
    //distancia do wrap
    texto_scribble_ext(_x, _y, txt(dados.descricao), _xscale, _yscale, 1,,, alpha_desc,,, wrap);
}

desenha_valor = function(_x, _y)
{
    var _xscale = (escala_txt - .5) * escala_efeito.xscale;
    var _yscale = (escala_txt - .5) * escala_efeito.yscale;
    
    texto_scribble(_x, _y, texto_valor, _xscale, _yscale, 1, 1,, alpha);
}

desenha_fundo_custo = function(_y)
{
    var _cor = cor;
    
    //posição do fundo
    var _x1 = x_caixa + margem * escala_efeito.xscale;
    var _x2 = x_caixa + caixa_width - margem * escala_efeito.xscale;
    var _y2 = y_caixa + caixa_height - espaco_fundo_custo * escala_efeito.yscale;
    
    //aplicando efeito do alpha
    draw_set_alpha(alpha - .5)
    draw_rectangle_colour(_x1, _y, _x2, _y2, _cor, _cor, _cor, _cor, 0);
    draw_set_alpha(1)
}

desenha_level = function(_x, _y)
{
    //caixa do level
    var _xscale = escala * escala_efeito.xscale;
    var _yscale = escala * escala_efeito.yscale;
    
    draw_sprite_ext(spr_caixa_upgrade_level, 0, _x, _y, _xscale, _yscale, 0, cor, alpha);
    
    //level
    var _txt_xscale = escala_txt * escala_efeito.xscale;
    var _txt_yscale = escala_txt * escala_efeito.yscale;
    
    texto_scribble(_x, _y, texto_level, _txt_xscale, _txt_yscale, 1, 1,, alpha);
}

desenha_custo = function(_x, _y)
{
    var _xscale = escala_txt * escala_efeito.xscale;
    var _yscale = escala_txt * escala_efeito.yscale;
    
    texto_scribble(_x, _y, texto_custo, _xscale, _yscale, 1, 1,, alpha);
}

//desenhando todos os textos juntos
desenha_conteudo = function()
{
    //y dos desenhos
    var _yy = y_caixa;
    
    //nome
    desenha_nome(x_geral, _yy);
    _yy += espaco_nome * escala_efeito.yscale;
    
    //descricao
    desenha_descricao(x_geral, _yy);
    _yy += (desc_height + espaco_desc) * escala_efeito.yscale;
    
    //valor
    desenha_valor(x_geral, _yy);
    _yy += espaco_valor * escala_efeito.yscale;
    
    //fundo do custo
    desenha_fundo_custo(_yy);
    
    //level
    desenha_level(x_geral, _yy);
    _yy += espaco_level * escala_efeito.yscale;
    
    //custo
    desenha_custo(x_geral, _yy);
    
    desenha_caixa_brilha();
}

monta_textos();