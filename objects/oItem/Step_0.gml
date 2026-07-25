if timer < 0{
    timer = 0;
}

if(abs(amplitude) > .1){
    amplitude*=decaimento;
    angulo+=velocidade;
    image_xscale = SpawnAnimation(1, amplitude, angulo);
    image_yscale = SpawnAnimation(1, amplitude, angulo);
}