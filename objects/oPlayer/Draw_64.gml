draw_sprite_ext(sItem, 0, 25, 25, 2, 2, 0, c_white, 1);

var _color = c_white;
if(array_length(mochila) == maxCap){
    _color = c_red;
}
var _txt = draw_text_transformed_colour(35 + sprite_get_width(sItem), 10, $"{array_length(mochila)} / {maxCap}", 2, 2, 0, _color, _color, _color, _color, 1);

if(textoDeploy){
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text_transformed(window_get_width() / 2, window_get_height() - 40, "press SPACE", 3, 3, 0)
}

if(state == STATES.DEPLOY){
    draw_set_colour(c_lime);
    var _barraX     = window_get_width() / 2 + 100;
    var _barraY     = window_get_height() - 50;
    var _barraLarg  = 150;
    var _barraAlt   = 20;
    var _porc = deployTime / maxDeployTime;
    var _barraDeploy = _barraLarg * _porc;
    
    draw_rectangle(_barraX, _barraY, _barraX - _barraDeploy, _barraY + _barraAlt, false);
}

draw_set_colour(c_white);
draw_set_halign(0);
draw_set_valign(0);