if (global.state != "play" || global.paused) exit;
x -= global.scroll_speed;          // rola para a esquerda
if (x < -200) instance_destroy();  // some quando sai da tela