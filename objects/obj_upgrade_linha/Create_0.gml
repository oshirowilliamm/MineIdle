margem = 2;




dados_linha = function(_filho)
{
    //cor padrão
    var _cor = c_white;
    var _alpha = .7;
    
    //filho comprado
    if (_filho.dados.level_atual > 0)
    {
        _cor = cor_upgrade_compra;
        
        //n tem dinheiro
        if (global.dados.moeda < _filho.dados.get_custo() || !_filho.dados.tem_cristal())
        {
            _cor = cor_upgrade_bloqueado;
        }
    }
    //nao foi comprado
    else
    {
        _alpha = .6 + sin(3 * current_time / 1000) * .3;
    }
    
    //level maximo
    if (_filho.dados.level_atual >= _filho.dados.level_max)
    {
        _cor = cor_upgrade_max;
    }
    
    return
    {
        cor: _cor,
        alpha: _alpha,
    }
}

desenha_brilho_linha = function(_x, _y, _yscale, _angle, _cor, _alpha)
{
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_upgrade_linha_halo, 0, _x, _y, 1, _yscale, _angle, _cor, .7 * _alpha);
    gpu_set_blendmode(bm_normal);
}

desenha_linha = function(_pai, _filho)
{
    //se o filho n existe, sai
    if (!instance_exists(_filho)) return;
    
    //pegando os dados
    var _dados = dados_linha(_filho);
    var _cor = _dados.cor;
    var _alpha = _dados.alpha;
    
    //distancia e direção da linha
    var _dist = point_distance(_pai.x, _pai.y_efeito, _filho.x, _filho.y_efeito);
    var _dir = point_direction(_pai.x, _pai.y_efeito, _filho.x, _filho.y_efeito);
    
    //raio do pai e do filho
    var _raio_pai = (sprite_get_width(spr_upgrade_fundo) / 2) * _pai.escala.xscale * _pai.image_xscale;
    var _raio_filho = (sprite_get_width(spr_upgrade_fundo) / 2) * _filho.escala.xscale * _filho.image_xscale;
    
    //posição
    var _x = _pai.x + lengthdir_x(_raio_pai + margem, _dir);
    var _y = _pai.y_efeito + lengthdir_y(_raio_pai + margem, _dir);
    
    //tamanho
    var _tam = _dist - _raio_pai - _raio_filho - margem * 2;
    _tam *= _filho.progresso_linha;
    var _yscale = _tam / sprite_height;
    
    //desenhando linha
    desenha_brilho_linha(_x, _y, _yscale, _dir + 90, _cor, _alpha);
    draw_sprite_ext(sprite_index, 0, _x, _y, 1, _yscale, _dir + 90, _cor, _alpha);
}