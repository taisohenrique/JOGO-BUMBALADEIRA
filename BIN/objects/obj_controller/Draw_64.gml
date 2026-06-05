var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_color(c_white);

// =====================================================
// MENU PRINCIPAL
// =====================================================
if (global.state == "menu")
{
draw_set_halign(fa_center);

draw_set_color(c_yellow);
draw_text(_gw/2, 80, "BUMBA-LADEIRA");

draw_set_color(c_white);
draw_text(_gw/2, 130, "Salve o Sao Joao!");

if (btn("Iniciar Partida", 250))
{
    start_game();
}

if (btn("Configuracoes", 320))
{
    global.state = "settings";
}

if (btn("Creditos", 390))
{
    global.state = "credits";
}

if (btn("Sair", 460))
{
    game_end();
}


}

// =====================================================
// CONFIGURACOES
// =====================================================
else if (global.state == "settings")
{
draw_set_halign(fa_center);


draw_set_color(c_yellow);
draw_text(_gw/2, 80, "CONFIGURACOES");

draw_set_color(c_white);

if (btn("Musica: " + string(global.bgm_on), 250))
{
    global.bgm_on = !global.bgm_on;
}

if (btn("Efeitos: " + string(global.sfx_on), 320))
{
    global.sfx_on = !global.sfx_on;
}

if (btn("Voltar", 450))
{
    global.state = "menu";
}


}

// =====================================================
// CREDITOS
// =====================================================
else if (global.state == "credits")
{
draw_set_halign(fa_center);


draw_set_color(c_yellow);
draw_text(_gw/2, 60, "CREDITOS");

draw_set_color(c_white);

draw_text(_gw/2,120,"Tassio Henrique");
draw_text(_gw/2,150,"Marcio da Silva Santos");
draw_text(_gw/2,180,"Gabriel dos Anjos");
draw_text(_gw/2,210,"Ian Chaves");
draw_text(_gw/2,240,"Davi Torres");
draw_text(_gw/2,270,"Gabriel Carvalho");
draw_text(_gw/2,300,"Carlos Eduardo Souza");

if (btn("Voltar", 450))
{
    global.state = "menu";
}


}

// =====================================================
// GAMEPLAY
// =====================================================
else if (global.state == "play")
{
draw_set_halign(fa_left);


// Distancia
draw_set_color(c_white);
draw_text(20,20,
    "Distancia: " +
    string(floor(global.distance)) +
    "m");

// Matracas
draw_text(20,50,
    "Matracas: " +
    string(global.coins));

// Barra de ritmo
draw_text(320,0,"RITMO");

draw_set_color(c_black);
draw_rectangle(300,20,500,40,false);

if (global.rhythm > 60)
{
    draw_set_color(c_lime);
}
else if (global.rhythm > 20)
{
    draw_set_color(c_yellow);
}
else
{
    if (current_time div 250 mod 2 == 0)
        draw_set_color(c_red);
    else
        draw_set_color(c_white);
}

draw_rectangle(
    300,
    20,
    300 + (global.rhythm * 2),
    40,
    false
);

// Pausa
if (global.paused)
{
    draw_set_halign(fa_center);

    draw_set_color(c_black);
    draw_rectangle(
        0,
        0,
        _gw,
        _gh,
        false
    );

    draw_set_color(c_white);

    draw_text(_gw/2,180,"PAUSADO");
    draw_text(_gw/2,240,"Pressione ESC");
}


}

// =====================================================
// GAME OVER
// =====================================================
else if (global.state == "over")
{
draw_set_halign(fa_center);


draw_set_color(c_red);
draw_text(_gw/2,100,"GAME OVER");

draw_set_color(c_white);

draw_text(
    _gw/2,
    180,
    "Distancia: " +
    string(floor(global.distance)) +
    "m"
);

draw_text(
    _gw/2,
    220,
    "Matracas: " +
    string(global.coins)
);

draw_text(
    _gw/2,
    260,
    "Recorde: " +
    string(floor(global.record)) +
    "m"
);

if (btn("Jogar Novamente",340))
{
    start_game();
}

if (btn("Menu Principal",410))
{
    global.state = "menu";
}


}

// =====================================================
// VITORIA
// =====================================================
else if (global.state == "win")
{
draw_set_halign(fa_center);


draw_set_color(c_yellow);
draw_text(_gw/2,100,"VOCE CHEGOU AO ARRAIAL!");

draw_set_color(c_white);

draw_text(
    _gw/2,
    180,
    "Distancia: " +
    string(floor(global.distance)) +
    "m"
);

draw_text(
    _gw/2,
    220,
    "Matracas: " +
    string(global.coins)
);

if (btn("Jogar Novamente",340))
{
    start_game();
}

if (btn("Menu Principal",410))
{
    global.state = "menu";
}

}
