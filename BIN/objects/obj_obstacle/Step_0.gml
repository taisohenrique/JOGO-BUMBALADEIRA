if (global.state != "play" || global.paused) exit;
x -= global.scroll_speed;
if (x < -200) instance_destroy();