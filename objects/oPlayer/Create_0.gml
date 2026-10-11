enum STATES{
    FREE,
    TALKING,
    DEPLOY,
    SHOPPING
}


depth = 1;

// Movimentação
spd = 3;
hspd = 0;
vspd = 0;
moveX = 0;
moveY = 0;
acc = .05;
dcc = .1;

// Deploy
mochila = [];
maxCap = 3;
deployTime = 30;
maxDeployTime = deployTime;
textoDeploy = false;

state = STATES.FREE;

// Animação nascimento
amplitude = -2;
decaimento = .9;
angulo = 0;
velocidade = 15;

// Carregamento de itens
historico_pos = [];