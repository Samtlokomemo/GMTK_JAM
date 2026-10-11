draw_self();
var _padding = 10;
var _str = $"{compra}\n${preco}";

//draw_sprite_stretched(sprite_index, 0, x - _padding, y - _padding, string_width(_str) + _padding * 2, 50)

draw_set_font(fntDialogo);
draw_set_colour(c_black);
draw_text(x, y, _str);
