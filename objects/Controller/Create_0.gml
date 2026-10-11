//Adiciona aleatoriedade
randomise();

// Iniciando os objetos
centerX = room_width / 2;
centerY = room_height / 2;

instance_create_layer(centerX, centerY, "Instances", oPlayer);
instance_create_layer(centerX - 100, centerY - 50, "Controllers", oCamera);

instance_create_layer(centerX, centerY, "Instances", oPortal);


function reset(_target){
    instance_destroy(oPlayer);
    instance_create_layer(_target.x, _target.y, "Instances", oPlayer);

}

global.level = 0;

global.aumento = 100;

// TIMER  E SAFE AREA
tempo = 10;
global.gameTimer = time_source_create(time_source_game, tempo, time_source_units_seconds, reset, [oPortal], -1);
time_source_start(global.gameTimer);

lvlUP = false;
npc = noone;


// Game States
enum GAMESTATES{
    MENU,
    PLAY,
    SHOP,
    CUTSCENE
}

global.gameState = GAMESTATES.SHOP;