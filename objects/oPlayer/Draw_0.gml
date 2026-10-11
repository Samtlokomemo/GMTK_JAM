draw_self()

for (var i = 0; i < array_length(mochila); i++) {
    var _spr = object_get_sprite(mochila[i]);

    var _indice_alvo = (i + 1) * 10; 

    if (_indice_alvo < array_length(historico_pos)) {
        draw_sprite(_spr, 0, historico_pos[_indice_alvo].px, historico_pos[_indice_alvo].py);
    }
}


