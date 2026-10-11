if(global.gameState != GAMESTATES.PLAY) exit;

if(abs(amplitude) > .1){
    amplitude*=decaimento;
    angulo+=velocidade;
    image_xscale = SpawnAnimation(1, amplitude, angulo);
    image_yscale = SpawnAnimation(1, amplitude, angulo);
}

switch (state) {
	case STATES.FREE:
        var _up     = keyboard_check(ord("W"));
        var _left   = keyboard_check(ord("A"));
        var _down   = keyboard_check(ord("S"));
        var _right  = keyboard_check(ord("D"));
        
        var _moving = _right - _left != 0 || _down - _up != 0;
        
        var _dir = point_direction(0, 0, _right - _left, _down - _up);
      
        if(_left){
            image_xscale = -1;
        }else if(_right){
            image_xscale = 1;
        }
        
        moveX = lengthdir_x(spd * _moving, _dir);
        hspd = lerp(hspd, moveX, acc);
        
        
        moveY = lengthdir_y(spd * _moving, _dir);
        vspd = lerp(vspd, moveY, acc);
        
        if(place_meeting(x, y, oPortal) and array_length(mochila) > 0){
            textoDeploy = true;
            if (keyboard_check_pressed(vk_space)){
                textoDeploy = false;
                deployTime = 30;
                state = STATES.DEPLOY;                
            }
        }
        
        if (array_length(historico_pos) == 0 or x != historico_pos[0].px or y != historico_pos[0].py){
           array_insert(historico_pos, 0, { px: x, py: y });
           
           if (array_length(historico_pos) > 60) {
               array_pop(historico_pos);
           }
        }
        break;
    case STATES.TALKING:
        vspd = lerp(vspd, 0, dcc);
        hspd = lerp(hspd, 0, dcc);
        break;
    case STATES.DEPLOY:
        vspd = lerp(vspd, 0, dcc);
        hspd = lerp(hspd, 0, dcc);
        deployTime--;
        if(deployTime <= 0){
           deployTime = 30;
           array_shift(mochila);
           if(array_length(mochila) == 0){
               with (oItem) { 
                   instance_create_layer(oPlayer.x, oPlayer.y, "Controllers", oIndicador, {meuItem: id});
               }
               state = STATES.FREE; 
               SpawnItem(2);
           }
           oPortal.inventario+=1;
        }
        if keyboard_check_pressed(vk_space){
            state = STATES.FREE;
        }
        break;
    case STATES.SHOPPING:
        
        break;
}

x += hspd;
y += vspd;

