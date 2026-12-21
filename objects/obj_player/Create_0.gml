//efeitos
escala = new efeito_escala();
inicia_efeito_brilho();

//variaveis de movimento
hspd = 0;
vspd = 0;
yy = y;
direcao = 1;
dir = 1;

//variaveis pra colisao
colisoes_originais = noone;
colisoes = noone;

//variaveis de estado
estado = noone;
tempo_desmaio = 0;

//variaveis para minerar
usando_equip = false;
golpe_aplicado = false;

//picareta atual
picareta = instance_create_depth(x, y, depth, obj_picareta);
picareta.dono = id;

//variaveis de stamina
dano_stamina = 1.5 / FPS;

//variaveis para tecla de interação
tecla = noone;
alcance_tecla = 40;

//variaveis pro passo
tempo_passo = 27;
timer_passo = 0;

//variaveis pro mapa pro voo
grade = noone;
path = path_add();
x_inicio = 205;
y_inicio = 280;
spd_voo = 2;

//reinicio da mina
reiniciando = false;




//metodos de movimento
inputs = function()
{
    left    = keyboard_check(ord("A"));
    right   = keyboard_check(ord("D"));
    up      = keyboard_check(ord("W"));
    down    = keyboard_check(ord("S"));
    click   = upgrade_valor("inicio") > 0 ? global.mouse_hold : global.mouse_pressed;
}

som_passo = function()
{
    //passando o timer do passo
    if (timer_passo > 0)
    {
        timer_passo--;
    }
    //se o timer passou e o player esta visivel
    else if (visible)
    {
        //tocando o som de passo
        var _passos = choose(snd_passo0, snd_passo1, snd_passo2, snd_passo3, snd_passo4);
        toca_som(_passos, .1);
        
        //reseta o timer do passo
        timer_passo = tempo_passo;
    }
}

aplica_velocidade = function()
{
    //descobrindo direção (-1, 0, 1)
    var _xaxis = right - left;
    var _yaxis = down - up;
    
    //se ta se movendo, aplica velocidade
    if (_xaxis != 0 || _yaxis != 0)
    {
        //pegando a direção q o player vai andar
        var _dir = point_direction(0, 0, _xaxis, _yaxis);
        
        //velocidade base
        var _spd = upgrade_valor("velocidade") * 1.2 / 100;
        
        //se tiver no limite, fica rapido
        if (global.dados.stamina_atual <= global.stamina_limite)
        {
            _spd *= 1 + upgrade_valor("stamina_velocidade") / 100;
        }
        
        //aplicando as velocidades de movimento
        hspd = lengthdir_x(_spd, _dir);
        vspd = lengthdir_y(_spd, _dir);
        
        //som de passo
        som_passo();
    }
    //se ta parado, fica parado
    else
    {
        hspd = 0;
        vspd = 0;
    }
}

movimento = function()
{
    //movendo e colisão
    move_and_collide(hspd, 0, colisoes, 12); //horizontal
    move_and_collide(0, vspd, colisoes, 12); //vertical
}

ajusta_direcao = function()
{
    //pegando a direção do mouse
    var _dir = point_direction(x, y, mouse_x, mouse_y);
    
    //aplicando na direção do player
    direcao = round(_dir / 90) % 4;
}

controla_player = function()
{
    inputs();
    aplica_velocidade();
    ajusta_direcao();
}

//auxilio pro estado
define_sprite = function(_spr_front, _spr_side, _spr_back)
{
    var _sprite = sprite_index;
    
    //definindo as sprites de acordo com a direção
    switch (direcao) 
    {
        //direita
    	case 0: 
        {
            _sprite = _spr_side; 
            dir = 1;
            break;
        }
        
        //cima
        case 1: 
        {
            _sprite = _spr_back; 
            dir = 1;
            break;
        }
        
        //esquerda
        case 2: 
        {
            _sprite = _spr_side; 
            dir = -1;
            break;
        }
        
        //baixo
        case 3: 
        {
            _sprite = _spr_front; 
            dir = 1;
            break;
        }
    }
    
    //aplicando sprite
    if (sprite_index != _sprite)
    {
        sprite_index = _sprite;
    }
}

//metodos de mineração
usa_equipamento = function()
{
    if (global.mouse_hud) return;
    
    if (click && array_contains(global.rooms_mina, room))
    {
        //se o equip ainda n ta sendo usado e o cooldown deixar
        if (!usando_equip && picareta.cooldown_atual <= 0)
        {
            //avisando que to usando o equip
            usando_equip = true; 
            golpe_aplicado = false;
            
            //inicia o golpe da picareta
            picareta.inicia_golpe();
            
            estado = estado_minerando;
            image_index = 0;
            
            //velocidade da picareta
            image_speed = 30 / max(1, picareta_cooldown());
        }
    }
}

quebra_bloco = function()
{
    //quebra quando chegar no frame certo
    if (image_index >= 2 && !golpe_aplicado)
    {
        //realizando o golpe da picareta
        picareta.aplica_golpe();
        
        //efeito
        escala.squash(1.5, .8);
        
        //aplicando golpe
        golpe_aplicado = true;
    }
}

fim_animacao_minerar = function()
{
    golpe_aplicado = false;
    
    //se continuar minerando
    if (click && picareta.cooldown_atual <= 0)
    {
        image_index = 0;
        picareta.inicia_golpe();
    }
    //se parar de minerar
    else
    {
        usando_equip = false;
        picareta.encerra_golpe();
        estado = estado_andando;
        
        //voltando a velocidade
        image_speed = 1;
    }
}

cancela_mineracao = function()
{
    //resetando a picareta
    with (picareta)
    {
        encerra_golpe();
        cooldown_atual = 0;
    }
    
    usando_equip = false;
    golpe_aplicado = false;
    image_speed = 1;
}

//metodos de estado
estado_parado = function()
{
    controla_player();
    
    //definindo sprite
    define_sprite(spr_player_idle_front, spr_player_idle_side, spr_player_idle_back);
    
    //mudando pro estado andando
    if (right xor left || up xor down) estado = estado_andando;
    
    //mudando pro estado minerando
    usa_equipamento();
}

estado_andando = function()
{
    controla_player();
    
    //definindo sprite
    define_sprite(spr_player_run_front, spr_player_run_side, spr_player_run_back);
    
    //mudando pro estado parado
    if (hspd == 0 && vspd == 0) estado = estado_parado;
    
    //mudando pro estado minerando
    usa_equipamento();
}

estado_minerando = function()
{
    controla_player();
    
    //definindo sprite de acordo com estado 
    var _andando = hspd != 0 || vspd != 0;
    
    if (_andando)
    {
        define_sprite(spr_player_pic_atk_run_front, spr_player_pic_atk_run_side, spr_player_pic_atk_run_back);
    }
    else
    {
        define_sprite(spr_player_pic_atk_idle_front, spr_player_pic_atk_idle_side, spr_player_pic_atk_idle_back);
    }
    
    //quebrando o bloco
    quebra_bloco();
}

estado_voando = function()
{
    cancela_mineracao();
        
    define_sprite(spr_player_idle_front, spr_player_idle_side, spr_player_idle_back);
    ajusta_direcao();
    
    //fica parado
    hspd = 0;
    vspd = 0;
    
    //ao chegar no destino
    if (path_position >= 1)
    {
        path_end();
        estado = estado_parado;
    }
}

estado_desmaio = function()
{
    cancela_mineracao();
    
    //fica parado
    hspd = 0;
    vspd = 0;
    
    //sprite de cansado
    define_sprite(spr_player_idle_front, spr_player_idle_side, spr_player_idle_back);
    image_angle = lerp(image_angle, 90, .1);
    
    //rodando o tempo de desmaio
    tempo_desmaio++;
    
    //qnd o tempo passar, rola a transição
    if (tempo_desmaio >= 1.5 * FPS)
    {
        global.jornada_aberta = true;
    }
}

estado_transicao = function()
{
    cancela_mineracao();
    path_end();
    
    define_sprite(spr_player_idle_front, spr_player_idle_side, spr_player_idle_back);
    
    //fica parado
    hspd = 0;
    vspd = 0;
    
    //se acabou a transicao, sai do estado
    if (!global.transicao) 
    {
        estado = estado_parado;
    }
}

estado_desativado = function()
{
    cancela_mineracao();
    define_sprite(spr_player_idle_front, spr_player_idle_side, spr_player_idle_back);
    hspd = 0;
    vspd = 0; 
}

#region Outros Métodos
    
    //stamina
    perde_itens = function()
    {
        var _salvos = [];
        var _upgrade = upgrade_valor("perde_menos");
        
        //drops saindo do player
        for (var i = 0; i < array_length(global.mochila.itens); i++) 
        {
            var _drop = global.mochila.itens[i];
            
            //sorteando os itens que vão perder
            if (random(100) < _upgrade)
            {
                array_push(_salvos, _drop);
                continue;
            }
            
            var _minerio = global.minerios[$ _drop];
            
            //criando os drops
            var _infos = {index: _minerio.sprite, tipo: _drop};
            var _obj = instance_create_depth(x, y, depth, obj_drop, _infos);
            
            //mudando o movimento deles
            _obj.hspd = lengthdir_x(6, random(360));
            _obj.vspd = lengthdir_y(6, random(360));
        }
        
        //esvaziando a mochila
        mochila_esvazia();
        
        //colocando de volta os itens salvos na mochila
        for (var i = 0; i < array_length(_salvos); i++) 
        {
        	mochila_guarda(_salvos[i]);
        }
        
        //aplicando o peso
        obj_hud_mochila.peso_atual = global.mochila.peso_atual;
    }
    
    efeito_stamina = function()
    {
        //se estiver fora da mina, recarrega a stamina
        if (!array_contains(global.rooms_mina, room))
        {
            global.dados.stamina_atual = global.stamina_max * (1 + upgrade_valor("stamina") / 100);
        }
        //se estiver na mina
        else
        {
            //perdendo stamina aos poucos
            if (!global.transicao && estado != estado_desativado)
            {
                global.dados.stamina_atual -= dano_stamina;
            }
            
            //estamina acabou
            if (global.dados.stamina_atual <= 0)
            {
                if (estado != estado_desmaio && estado != estado_transicao)
                {
                    //tirando o path do voo
                    path_end();
                    
                    //indo pro estado de desmaio
                    estado = estado_desmaio;
                    tempo_desmaio = 0;
                    
                    //perdendo os itens
                    perde_itens();
                }
            }
        }
        
        //garatindo que a stamina zere
        if (global.dados.stamina_atual < 0)
        {
            global.dados.stamina_atual = 0;
        }
    }
    
    //mochila
    descarrega_mochila = function()
    {
        for (var i = 0; i < array_length(global.mochila.itens); i++)
        {
            var _item = global.mochila.itens[i];
            
            //criando a chave
            if (global.inventario_global.minerios[$ _item] == undefined)
            {
                global.inventario_global.minerios[$ _item] = 0;
            }
            
            //adicionando os itens no inventario global
            global.inventario_global.minerios[$ _item]++;
        }
        
        //zerando a mochila
        global.mochila.itens = [];
        global.mochila.peso_atual = 0;
    }
    
    //metodos de room e posição
    player_spawn_posicao = function()
    {
        if (global.spawn_x != -1 && global.spawn_y != -1)
        {
            //colocando a posição do player na posição do spawn
            x = global.spawn_x;
            y = global.spawn_y;
            
            //resetando o valor do spawn
            global.spawn_x = -1;
            global.spawn_y = -1;
            
            //resetando variaveis do player
            image_index = 0;
            image_xscale = 1;
            image_yscale = 1;
            image_angle = 0;
            tempo_desmaio = 0;
            
            //resetando picareta
            cancela_mineracao();
            
            //garatindo seu estado
            estado = estado_parado;
        }
    }
    
    atualiza_colisao = function()
    {
        var _tile = noone;
        
        if (layer_exists("Tile_Parede"))
        {
            _tile = layer_tilemap_get_id("Tile_Parede");
        }
        
        colisoes_originais = [obj_colisao, _tile];
        colisoes = colisoes_originais;
    }
    
    consulta_transicao = function()
    {
        //se tiver em transição, congela o player
        if (global.transicao)
        {
            estado = estado_transicao;
        }
    }
    
    em_room_loja = function()
    {
        //desativando o player nas rooms de loja
        if (array_contains(global.rooms_loja, room))
        {
            //travando o player
            visible = false;
            hspd = 0;
            vspd = 0;
            
            //deixando no centro
            x = room_width / 2;
            y = room_height / 2;
        }
        else
        {
            visible = true;
        }
    }
    
    ajusta_depth = function()
    {
        //fora da mina
        if (!array_contains(global.rooms_mina, room))
        {
            depth = -y;
        }
        //na mina
        else
        {
            depth = layer_get_depth("Tile_Parede") - 10;
        }
    }
    
    tecla_interacao = function()
    {
        //pegando o alvo primeiro
        var _alvo = noone;
        var _alcance = alcance_tecla;
        
        with (obj_interagiveis) 
        {
            //so interage se tiver acao
            if (acao == noone) continue;
            
            //pegando a distancia do obj mais proximo
            var _dist = point_distance(x_interacao, y_interacao, other.x, other.y);
            
            if (_dist <= _alcance)
            {
                _alcance = _dist;
                _alvo = id;
            }
        }
        
        //destruindo a tecla
        if (_alvo == noone)
        {
            if (instance_exists(tecla)) tecla.estado = tecla.fim;
            tecla = noone;
            return;
        }
        
        //criando a tecla
        if (!instance_exists(tecla))
        {
            tecla = instance_create_depth(x, y, -999, obj_tecla);
        }
        
        //interação
        if (keyboard_check_pressed(ord("E")))
        {
            _alvo.acao();
        }
    }
    
    //voltar pra vila
    cria_grade = function()
    {
        //criando uma grade nova
        if (grade != noone) mp_grid_destroy(grade);
        grade = mp_grid_create(0, 11, room_width div 32, room_height div 32, 32, 32);
        
        //marcando os blocos
        for (var i = 0; i < MAX_COLUNAS; i++) 
        {
        	for (var j = 0; j < MAX_LINHAS; j++) 
            {
            	if (global.blocos_struct[i][j] != "vazio")
                {
                    var _x = (X_INICIAL + i * BLOCO_WIDTH) div 32;
                    var _y = (Y_INICIAL + j * BLOCO_HEIGHT) div 32;
                    
                    mp_grid_add_cell(grade, _x, _y);
                }
            }
        }
        
        //marcando as paredes do tilemap
        var _tile = layer_tilemap_get_id("Tile_Parede");
        
        for (var i = 0; i < room_width div 32; i++) 
        {
        	for (var j = 0; j < room_height div 32; j++) 
            {
            	if (tilemap_get(_tile, i, j) > 0)
                {
                    mp_grid_add_cell(grade, i, j);
                }
            }
        }
    }
    
    volta_inicio = function()
    {
        cancela_mineracao();
        
        //criando a grade
        cria_grade();
        
        //criando o caminho do sapo até o inicio da vila pela grade
        var _caminho_existe = mp_grid_path(grade, path, x, y, x_inicio, y_inicio, false);
        
        //iniciando o caminho
        if (_caminho_existe)
        {
            path_start(path, spd_voo, path_action_stop, true);
            estado = estado_voando;
        }
    }
    
    //metodo com os metodos 
    outras_funcoes = function()
    {
        efeito_stamina();
        consulta_transicao();
        em_room_loja();
        ajusta_depth();
        tecla_interacao();
    }
    
#endregion




//aplicamendo meu estado
estado = estado_parado;

//atualizando colisao
atualiza_colisao();

//criando minha sombra
sombra = instance_create_depth(x, y, 1, obj_sombra);
sombra.dono = id;
sombra.escala = .7;