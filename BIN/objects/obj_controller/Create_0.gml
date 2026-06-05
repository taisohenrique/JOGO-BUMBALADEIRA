// ===== ESTADO DO JOGO =====
global.state  = "menu";
global.paused = false;

// ===== VARIÁVEIS DA PARTIDA =====
global.scroll_speed = 6;
global.distance     = 0;
global.coins        = 0;
global.rhythm       = 100;
global.record       = 0;
global.win_dist     = 5000;

// ===== ÁUDIO =====
global.bgm_on = true;
global.sfx_on = true;

// ===== CONTROLE DO CENÁRIO =====
spawn_cd    = 0;
buraco_cont = 0;

// ===== FUNDO =====
bg_atual = noone;

var _lay = layer_get_id("Background");
var _bg  = layer_background_get_id(_lay);

layer_background_sprite(_bg, spr_bg1);
layer_background_stretch(_bg, true);

// ===== FUNÇÃO: COMEÇAR PARTIDA =====
start_game = function()
{
    with (obj_player)   instance_destroy();
    with (obj_ground)   instance_destroy();
    with (obj_obstacle) instance_destroy();
    with (obj_coin)     instance_destroy();

    global.scroll_speed = 6;
    global.distance     = 0;
    global.coins        = 0;
    global.rhythm       = 100;
    global.paused       = false;

    spawn_cd    = 0;
    buraco_cont = 0;

    var _ychao = room_height - 80;

    for (var _x = 0; _x <= room_width + 128; _x += 64)
    {
        instance_create_layer(_x, _ychao, "Instances", obj_ground);
    }

    // AJUSTADO AQUI: Bumbinha nasce mais alto para não prender no chão
    instance_create_layer(
        200,
        _ychao - 80, 
        "Instances",
        obj_player
    );

    global.state = "play";
};

// ===== BOTÃO =====
btn = function(_txt, _yy)
{
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    var _gw = display_get_gui_width();

    var _tw = string_width(_txt);
    var _th = string_height(_txt);

    var _x1 = _gw / 2 - _tw / 2 - 12;
    var _x2 = _gw / 2 + _tw / 2 + 12;

    var _y1 = _yy - 6;
    var _y2 = _yy + _th + 6;

    var _hover = point_in_rectangle(
        _mx, _my,
        _x1, _y1,
        _x2, _y2
    );

    draw_set_halign(fa_center);
    draw_set_valign(fa_top);

    draw_set_color(_hover ? c_yellow : c_white);
    draw_text(_gw / 2, _yy, _txt);

    draw_set_color(c_white);
    draw_set_halign(fa_left);

    return (_hover && mouse_check_button_pressed(mb_left));
};

obstacle_gap = 0;
coin_gap = 0;

// =========================================
// SISTEMA DE MENSAGEM DE TRANSIÇÃO
// =========================================
msg_lugar = "";
msg_timer = 0;

// NÃO CHAME start_game() AQUI
// O jogo deve começar pelo menu

// =========================================
// SISTEMA DE ÁUDIO
// =========================================
global.music_on = true;
global.sfx_on = true;

// Toca a música de fundo se estiver ativada
if (global.music_on) {
    audio_play_sound(snd_musica, 1, true); 
}