draw_self();
draw_set_font(fntDialogo);


var _tecla = "E";
var _clique = keyboard_check_pressed(ord(_tecla)) || mouse_check_button_pressed(mb_left);


if(place_meeting(x, y, oPlayer)){
    draw_text(x - 5, y - 30, _tecla)
    if(_clique){
        if(meuTexto == noone){
            meuTexto = instance_create_layer(x, y, "Controllers", oTexto);
            oPlayer.state = STATES.TALKING;
            meuTexto.texto = texto;
        }else{
            if(meuTexto.pag >= meuTexto.pagLimite){
                //Se acabou o texto
                oPlayer.state = STATES.FREE;
                instance_destroy(meuTexto);
                meuTexto = noone;
            }else{
                with(meuTexto){
                    if(letra < tamanhoDoTexto){
                        letra = tamanhoDoTexto;
                    }
                    else{
                        pag++; 
                        letra = 0; 
                    }
                }
            }
        }
    }
}else{
    if(_clique && meuTexto != noone){
        instance_destroy(meuTexto);
        meuTexto = noone;
    }
}