if(global.gameState != GAMESTATES.PLAY) exit;

if(lifeTimer > 0 and instance_exists(meuItem)){
    lifeTimer--;
    image_angle = point_direction(oPlayer.x, oPlayer.y, meuItem.x, meuItem.y);

    var _alvoX = oPlayer.x + lengthdir_x(raio, image_angle);
    x = lerp(x, _alvoX, .1);
    var _alvoY = oPlayer.y + lengthdir_y(raio, image_angle);
    y = lerp(y, _alvoY, .1);
    
    if(lifeTimer <= tempoMaximo * 0.3){ 
        osc = dsin(current_time);
        image_xscale = osc;
        image_yscale = osc;
    }
    image_alpha = (lifeTimer + osc * amplitude) / tempoMaximo;
}else{
    show_debug_message("destruido");
    instance_destroy(id);
}