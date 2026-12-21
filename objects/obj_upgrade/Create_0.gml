//efeitos
escala = new efeito_escala();
alpha_brilho = 0;

estado = "bloqueado"; //bloqueado / disponivel / comprado
pais = [];
dados = global.upgrades[$ upgrade];

//variaveis pro info
info = noone;

//y para o efeito de subir
y_efeito = y;

//variavel pro som
hover = false;

//variavel pro giro
dest_angle = 240;

//efeitos
cor = cor_upgrade_compra;
alpha = 1;
giro = false;

//efeito nas linhas
progresso_linha = 0;
progresso_spd = .04;
revelado = false;




//metodos de inicializacao
busca_pai = function()
{
    //rodando os meus filhos
    for (var i = 0; i < array_length(filhos); i++)
    {
        var _filho = filhos[i];
        
        //se o filho existe
        if (instance_exists(_filho))
        {
            //colocando eu como pai dele
            array_push(_filho.pais, id);
        }
    }
}

pais_comprados = function()
{
    //verificando se os pais foram desbloqueados
    for (var i = 0; i < array_length(pais); i++)
    {
        if (pais[i].dados.level_atual <= 0)
        {
            return false;
        }
    }
    
    return true;
}

checa_estado = function()
{
    //se chegou no level maximo
    if (dados.level_atual >= dados.level_max)
    {
        estado = "maximo";
    }
    //se n chegou no level maximo
    else
    {
        //se n tem pai, é o primeiro upgrade
        if (array_length(pais) <= 0)
        {
            estado = "disponivel";
        }
        //se tem
        else
        {   
            //se os pais foram comprados, disponivel, se nao, bloqueado
            estado = pais_comprados() ? "disponivel" : "bloqueado";
        }
    }
}

//efeitos
atualiza_cor = function()
{
    //cor padrão
    cor = cor_upgrade_compra;
    alpha = 1;
    
    //cor do level max
    if (dados.level_atual >= dados.level_max)
    {
        cor = cor_upgrade_max;
    }
    else
    {
        var _moeda_insuficiente = global.dados.moeda < dados.get_custo();
        var _cristal_insuficiente = !dados.tem_cristal();
        
        //se n tem moeda ou cristal o suficiente
        if (_moeda_insuficiente || _cristal_insuficiente)
        {
            cor = cor_upgrade_bloqueado;
            alpha = .5;
        }
    }   
}

efeitos_compra = function()
{
    atualiza_cor();
    
    //som
    audio_stop_sound(snd_compra_upgrade);
    toca_som(snd_compra_upgrade);
    
    //efeito do anel
    instance_create_depth(x, y_efeito, depth + 1, obj_efx_anel, {cor: cor});  
    
    //efeito de escala
    image_angle += 240;
    escala.squash(.6);
    y_efeito = ystart - 25;
    
    //efeito no info
    if (instance_exists(info)) info.efeito_compra();
    alpha_brilho = 1;
    
    //outros
    screenshake(10);
}

pais_revelados = function()
{
    for (var i = 0; i < array_length(pais); i++)
    {
        if (!pais[i].revelado) return false;
    }
    
    return true;
}

efeito_cascata = function()
{
    //linha crescendo
    if (pais_comprados() && pais_revelados())
    {
        progresso_linha = min(progresso_linha + progresso_spd, 1);
    }
    
    //upgrade nascendo em cascata
    if (!revelado)
    {
        //se a linha ja chegou, revela
        if (progresso_linha >= .8)
        {
            revelado = true;
            escala.squash(.2);
        }
        
        //se eh o primeiro upgrade, tbm revela
        if (array_length(pais) <= 0)
        {
            revelado = true;
            escala.squash(.2);
        }
    }
}

//metodos de interação
comprando = function()
{
    //se esta disponivel
    if (estado == "disponivel")
    {
        var _custo_moeda = dados.get_custo();
        var _custo_cristal = dados.get_custo_cristal();
        
        //comprando
        if (global.dados.moeda >= _custo_moeda && dados.tem_cristal())
        {
            //tirando dinheiro 
            global.dados.moeda -= _custo_moeda;
            
            //tirando cristal
            if (dados.cristal != "")
            {
                global.inventario_global.minerios[$ dados.cristal] -= _custo_cristal;
            }
            
            //sobe de level
            dados.level_atual++;
            
            //atualizando o estado, pra verificar o level
            checa_estado();
            
            efeitos_compra();
        }
    }
}

cria_info = function()
{
    //criando a info do upgrade
    if (!instance_exists(info))
    {
        var _struct = {dados_upgrade: dados, id_upgrade: upgrade, cor: cor};
        info = instance_create_layer(x, y, "Infos", obj_upgrade_info, _struct);
    }
    //se eu voltar com o mouse, ele para de se destruir
    else
    {
        info.destroi = false;
    }
}

selecao = function()
{
    //so mostra se n esta bloqueado
    if (estado == "bloqueado" || !revelado) return;
    
    var _mouse_sobre = point_in_circle(mouse_x, mouse_y, x, ystart, sprite_width / 2);
    
    if (_mouse_sobre)
    {
        global.cursor = 2;
        
        //hover 
        if (!hover)
        {
            toca_som(snd_hover, .1);
            hover = true;
        }
        
        //girando
        image_angle = lerp(image_angle, dest_angle, .1);
        
        //efeitos
        escala.atualiza(1.2);
        y_efeito = lerp(y_efeito, ystart - 20, .1);
        
        cria_info();
        
        //evento de compra do upgrade
        if (global.mouse_pressed) comprando();
    }
    else
    {
        //retornando efeitos
        escala.retorna();
        y_efeito = lerp(y_efeito, ystart, .1);
        hover = false;
        
        //voltando
        image_angle = lerp(image_angle, 0, .1);
        
        //destruindo a info
        if (instance_exists(info))
        {
            info.destroi = true;
        }
    }
}

//metodos de desenho
desenha_upgrade = function()
{
    //se tiver bloqueado, n mostra nada
    if (estado == "bloqueado" || !revelado) return;
    
    var _xscale = image_xscale * escala.xscale;
    var _yscale = image_yscale * escala.yscale;
    
    //brilho
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(spr_upgrade_fundo_halo, 0, x, y_efeito, _xscale, _yscale, 0, cor, .2);
    gpu_set_blendmode(bm_normal);
    
    //desenhando o upgrade
    draw_sprite_ext(sprite_index, image_index, x, y_efeito, _xscale, _yscale, image_angle, cor, alpha);
    draw_sprite_ext(spr_upgrade, dados.sprite, x, y_efeito, _xscale, _yscale, 0, c_white, alpha);
    
    //desenhando o efeito de brilho
    if (alpha_brilho > .1)
    {
        shader_set(sh_muda_cor);
        draw_sprite_ext(sprite_index, image_index, x, y_efeito, _xscale, _yscale, image_angle, c_white, alpha_brilho);
        draw_sprite_ext(spr_upgrade, dados.sprite, x, y_efeito, _xscale, _yscale, 0, c_white, alpha_brilho);
        shader_reset();
    }
}
