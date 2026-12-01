show_debug_message("cliquei")
if(array_length(oPlayer.mochila) < round(preco)){
    exit;
}
repeat (round(preco)) {
	array_shift(oPlayer.mochila);
    SpawnItem();
}
switch(compra){
    case "Vacilo de carga":
        show_debug_message("comprei")
        preco *= 1.3;
        oPlayer.maxCap += 3;
        break;
    case "Dilatação temporal":
        preco *= 1.5;
        Controller.tempo += 5;
        break;
    case "ima":
        preco *= 2;
        oItem.mask_index += 10;
        break;
}