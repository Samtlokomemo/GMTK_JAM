if(global.gameState != GAMESTATES.PLAY) exit;

if(abs(amplitude) > .1){
    amplitude*=decaimento;
    angulo+=velocidade;
    image_xscale = SpawnAnimation(1, amplitude, angulo);
    image_yscale = SpawnAnimation(1, amplitude, angulo);
}
