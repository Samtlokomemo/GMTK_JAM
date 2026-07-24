pagLimite = array_length(texto) - 1;

var _marginX = 30;
var _marginY = 100;
var _width = display_get_gui_width() - sprite_get_width(sTextbox)

draw_sprite_stretched(sTextbox, -1, _marginX, display_get_gui_height() - _marginY, _width, sprite_get_height(sTextbox) + 30);

//Efeito máquina de escrever
tamanhoDoTexto = string_length(texto[pag]);
if(letra <= tamanhoDoTexto){
    palavra = string_copy(texto[pag], 1, letra);
    letra++;
}

draw_set_font(fntDialogo);
draw_text_ext(_marginX + 10, display_get_gui_height() - (_marginY - 10), palavra, 30, _width - 10);
draw_set_font(-1);