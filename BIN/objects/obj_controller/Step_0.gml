// pausa só durante o jogo (tecla ESC)
if (global.state == "play" && keyboard_check_pressed(vk_escape))
{
    global.paused = !global.paused;
}

if (global.state == "play" && !global.paused)
{
    // =========================================
    // DIFICULDADE E VELOCIDADE
    // =========================================
    var _lvl = floor(global.distance / 500);
    global.scroll_speed = 4 + (global.distance / 1200);
    global.distance += global.scroll_speed * 0.12;

   // =========================================
    // FUNDO E MENSAGEM DE TRANSIÇÃO
    // =========================================
    var _quero;
    var _nome_lugar = "";

    // 1. Dunas (spr_bg3) | 2. Cachoeira (spr_bg2) | 3. Fogueira (spr_bg1)
    if (global.distance < 2000) {
        _quero = spr_bg3; // DUNAS
    }
    else if (global.distance < 4000) {
        _quero = spr_bg2; // CACHOEIRA
        _nome_lugar = "à Cachoeira";
    }
    else {
        _quero = spr_bg1; // FOGUEIRA
        _nome_lugar = "ao Arraial";
    }

    var _lay = layer_get_id("Backgrounds"); 
    var _bg  = layer_background_get_id(_lay);

    if (_quero != bg_atual)
    {
        bg_atual = _quero;
        layer_background_sprite(_bg, _quero);
        
        layer_background_stretch(_bg, false);
        layer_background_htiled(_bg, true);
        layer_background_vtiled(_bg, false);

        // Dispara a mensagem na tela apenas nas trocas (a partir de 2000m)
        if (global.distance >= 2000) {
            msg_lugar = "Bem-vindo! Você chegou " + _nome_lugar + "!";
            msg_timer = 180; // A mensagem fica na tela por 3 segundos
        }
    }

    // Aplica o movimento do fundo (Parallax)
    layer_hspeed(_lay, -(global.scroll_speed * 0.2));

    // Diminui o cronômetro da mensagem gradativamente
    if (msg_timer > 0) {
        msg_timer -= 1;
    } 

    // =========================================
    // BARRA DE RITMO
    // =========================================
    global.rhythm -= 0.02 + (_lvl * 0.002);

    if (global.rhythm <= 0)
    {
        global.rhythm = 0;
        if (global.distance > global.record)
            global.record = floor(global.distance);

        global.state = "over";
    }

    // =========================================
    // VITÓRIA
    // =========================================
    if (global.distance >= global.win_dist)
    {
        if (global.distance > global.record)
            global.record = floor(global.distance);

        global.state = "win";
    }

    // =========================================
    // GERAÇÃO DO CENÁRIO (Obstáculos e Matracas)
    // =========================================
    spawn_cd -= 1;

    if (spawn_cd <= 0)
    {
        spawn_cd = 12;

        var _x = room_width + 100;
        var _ychao = room_height - 80;

        // chão
        instance_create_layer(_x, _ychao, "Instances", obj_ground);

        // BARRIS (Obstáculos) - AGORA COM ESPAÇAMENTO MAIOR
        obstacle_gap += 1;
        if (obstacle_gap >= irandom_range(20, 30)) 
        {
            instance_create_layer(_x, _ychao - 48, "Instances", obj_obstacle);
            obstacle_gap = 0;
        }

        // MATRACAS (Moedas)
        coin_gap += 1;
        if (coin_gap >= irandom_range(2,4))
        {
            instance_create_layer(_x, _ychao - 100, "Instances", obj_coin);
            coin_gap = 0;
        }
    }
}