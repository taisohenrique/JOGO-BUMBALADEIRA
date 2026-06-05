if (global.state != "play" || global.paused) exit;
x -= global.scroll_speed;

// pegou a matraca?
if (place_meeting(x, y, obj_player)) {
    global.coins += 1;
    global.rhythm = min(global.rhythm + 12, 100); // reenche a barra
    // if (global.sfx_on) audio_play_sound(snd_moeda, 1, false);
    instance_destroy();
}

if (x < -200) instance_destroy();