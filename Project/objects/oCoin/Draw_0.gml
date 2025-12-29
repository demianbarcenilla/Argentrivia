var angle = sin(t/32)*15;
var _xdis = sin(t/16)*5;

draw_sprite_ext(sCoin, 0, x + _xdis +4, y +4, scale, scale, angle, c_black, 1);
draw_sprite_ext(sCoin, 0, x + _xdis, y, scale, scale, angle, c_white, 1);