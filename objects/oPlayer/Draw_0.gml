draw_self()

for (var i = 0; i < array_length(mochila); i++) {
    var _spr = object_get_sprite(mochila[i]);

    // O multiplicador 10 cria o espaçamento (cada item fica 10 frames atrás do outro).
    // O (i + 1) garante que o primeiro item da mochila não fique na mesma posição atual do jogador.
    var _indice_alvo = (i + 1) * 10; 

    // Checa se o histórico já tem frames suficientes gravados antes de tentar desenhar
    if (_indice_alvo < array_length(historico_pos)) {
        draw_sprite(_spr, 0, historico_pos[_indice_alvo].px, historico_pos[_indice_alvo].py);
    }
}