draw_self();
draw_set_font(fntDialogo);

var _tecla = "E";
var _clique = keyboard_check_pressed(ord(_tecla));


if(place_meeting(x, y, oPlayer)){
    draw_text(x - 5, y - 30, _tecla)
    if(_clique){
        global.gameState = GAMESTATES.SHOP;
    }
}