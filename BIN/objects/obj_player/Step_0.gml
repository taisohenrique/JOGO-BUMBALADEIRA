if (global.state != "play" || global.paused) exit;

// =========================================
// MOVIMENTO E PULO
// =========================================
// 1px abaixo encosta no chão?
var _no_chao = place_meeting(x, y + 1, obj_ground);

if (_no_chao) {
    coyote_timer = coyote_max;
    jumps_used   = 0;
    if (vsp > 0) vsp = 0;
} else if (coyote_timer > 0) {
    coyote_timer -= 1;
    if (coyote_timer == 0 && jumps_used == 0) jumps_used = 1;
}

// PULO (Espaço ou Clique)
if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) {
    if (jumps_used < max_jumps) {
        vsp = (jumps_used == 0) ? jump_force : djump_force;
        jumps_used += 1;
        coyote_timer = 0;
        
        // Som do pulo
        if (global.sfx_on) audio_play_sound(snd_pulo, 1, false);
    }
}

// Gravidade
vsp += grav;
if (vsp > 16) vsp = 16;

// Colisão vertical com o chão
if (place_meeting(x, y + vsp, obj_ground)) {
    var _s = sign(vsp);
    while (!place_meeting(x, y + _s, obj_ground)) y += _s;
    vsp = 0;
}
y += vsp;

// =========================================
// COLETA DE MATRACAS
// =========================================
var _moeda = instance_place(x, y, obj_coin);
if (_moeda != noone) {
    global.coins += 1; 
    if (global.sfx_on) audio_play_sound(snd_moeda, 1, false);
    instance_destroy(_moeda);
}

// =========================================
// MORTES
// =========================================
// 1. Obstáculo
if (place_meeting(x, y, obj_obstacle)) {
    global.state = "over";
    if (global.distance > global.record) global.record = global.distance;
    if (global.sfx_on) audio_play_sound(snd_over, 1, false);
}

// 2. Buraco
if (y > room_height + 50) {
    global.state = "over";
    if (global.distance > global.record) global.record = global.distance;
    if (global.sfx_on) audio_play_sound(snd_over, 1, false);
}

// =========================================
// ANIMAÇÃO DO BUMBINHA
// =========================================
if (!place_meeting(x, y + 1, obj_ground)) 
{
    if (jumps_used <= 1) {
        if (sprite_index != spr_player_pulo) {
            sprite_index = spr_player_pulo;
            image_index = 0;
        }
    } 
    else if (jumps_used == 2) {
        if (sprite_index != spr_player_pulo_duplo) {
            sprite_index = spr_player_pulo_duplo;
            image_index = 0;
        }
    }
} 
else 
{
    if (sprite_index != spr_player_correndo) {
        sprite_index = spr_player_correndo;
    }
}