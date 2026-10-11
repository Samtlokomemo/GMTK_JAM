if(global.gameState != GAMESTATES.PLAY) exit;

if(inventario >= objetivo){
    inventario -= objetivo;
    objetivo*=2;
    lvlUP = true;
}

if(lvlUP){
    global.level += 1;
    global.raio += global.aumento;
    SpawnItem(irandom(4));
    Controller.lvlUP = true;
    lvlUP = false;
}


if(raioVisual < global.raio){
    raioVisual = lerp(raioVisual, global.raio, .1)
}

var _colisao = collision_circle(x, y - sprite_height / 2, global.raio, oPlayer, true, true);
if !safeArea and _colisao{
    time_source_reset(global.gameTimer);
}else if safeArea and !_colisao{
    time_source_start(global.gameTimer);
}

safeArea = _colisao;