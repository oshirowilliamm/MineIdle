//aplicando as infos que veio do bloco
image_index = index;
tipo_item = tipo;
moeda = false;

//variaveis de movimentação
spd  = 0;
var _random = random(359);
hspd = lengthdir_x(2, _random); //anda um pouco
vspd = lengthdir_y(2, _random);

//variaveis de gravidade
z    = -1;
zspd = -3; 
grav = .3;
flutuando = false;

//variaveis de coleta
raio_player = 20 * (1 + upgrade_valor("alcance_coleta") / 100);
raio_coleta = 10;
tempo_andar = 30;
timer_andar = tempo_andar;

//variavel do efeito de onda
onda_spd = random_range(2, 4);

brilha = true;





desacelera = function()
{
    hspd = lerp(hspd, 0, .1);
    vspd = lerp(vspd, 0, .1);
    spd  = lerp(spd, 0, .1);
}

pula = function()
{
    //no ar, caindo
    if (!flutuando)
    {
        //aplicando a gravidade
        zspd += grav;
        z += zspd;
        
        //se bateu no chão, avisa q ta flutuando
        if (z >= 0)
        {
            z = 0;
            flutuando = true;
        }
    }
    //no chão, flutuando
    else
    {
        //efeito de onda
        z = (sin(onda_spd * current_time / 1000) + 1) / 2 * -5;
        
        //abaixando o timer
        if (timer_andar > 0) timer_andar--;
    }
    
    //se n comecou a andar, desacelera
    if (timer_andar > 0) desacelera();
}

//criando o drop caindo na mochila
item_caindo = function()
{
    if (!instance_exists(obj_hud_mochila)) return;
    
    var _x = obj_hud_mochila.x_mochila + random_range(-30, 30);
    var _drop = instance_create_layer(_x, -10, "HUD", obj_item_mochila);
    
    _drop.sprite_index = spr_minerios;
    _drop.image_index = global.minerios[$ tipo_item].sprite;
    _drop.peso = item_peso(tipo_item);
}

//se atrai até o player
coleta_moeda = function(_dist)
{
    //se for moeda
    if (_dist <= raio_coleta && moeda)
    {
        global.dados.moeda += 5;
        
        //efeito no player
        with (obj_player) 
        {
        	var _escala = random_range(.1, .3);
            escala.squash(1 + _escala, 1 + _escala);
            aplica_efeito_brilho(scribble_color_get("cor_venda"));
        }
        
        //som
        audio_stop_sound(snd_drop1);
        toca_som(snd_drop1, .5);
        
        //destruindo o drop
        instance_destroy();
        
        return;
    }
}

coleta = function(_dist)
{
    //se o drop ta no raio da coleta e tem espaço
    if (_dist <= raio_coleta && global.mochila.peso_atual < upgrade_valor("mochila"))
    {
        //guardano o item na mochila
        mochila_guarda(tipo_item);
        
        item_caindo();
        
        //efeito no player
        with (obj_player) 
        {
        	var _escala = random_range(.1, .3);
            escala.squash(1 + _escala, 1 + _escala);
            aplica_efeito_brilho(global.minerios[$ other.tipo_item].cor);
        }
        
        //som
        audio_stop_sound(snd_drop1);
        toca_som(snd_drop1, .5);
        
        //destruindo o drop
        instance_destroy();
    }
}

atrai = function()
{
    //só funciona se o player existir
    if (!instance_exists(obj_player)) return;
    
    //validações
    var _verifica_peso = global.mochila.peso_atual < upgrade_valor("mochila");
    var _timer_acabou = timer_andar <= 0;
    var _dist = point_distance(x, y, obj_player.x, obj_player.yy);
    var _dentro_raio = _dist <= raio_player;
    var _player_desmaio = obj_player.estado != obj_player.estado_desmaio;
    
    //se pode ser puxado
    if ((moeda || _verifica_peso) && _timer_acabou && _dentro_raio && _player_desmaio && !global.transicao)
    {
        //direção do drop pro player
        var _dir = point_direction(x, y, obj_player.x, obj_player.yy);
        
        //definindo movimentação
        spd  = lerp(spd, 10, .01);
        hspd = lengthdir_x(spd, _dir);
        vspd = lengthdir_y(spd, _dir);
        
        if (!moeda)
        {
            coleta(_dist);
        }
        else
        {
            coleta_moeda(_dist);
        }
    }
    else 
    {
        desacelera();
    }
}

controla_drop = function()
{
    depth = min(-y, layer_get_depth("Tile_Parede") - 10);
    
    pula();
    atrai();
    
    
    //movendo
    x += hspd;
    y += vspd;
}