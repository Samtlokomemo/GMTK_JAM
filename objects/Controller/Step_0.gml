// Eventos específicos envolvendo o level

if(lvlUP){
    lvlUP = false;
    switch (global.level) {
    	case 1:
            npc = instance_create_layer(oPortal.x + 63, oPortal.y - 77, "Instances", oNPCTutorial);
            with (npc) {
            	texto = ["Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla a sapien magna. Suspendisse imperdiet magna sed commodo posuere. Donec fermentum eros at magna maximus pulvinar. Curabitur ex urna, consequat in placerat sed, lobortis ut sem. Integer vulputate ut felis a elementum. Donec tempor, magna in scelerisque volutpat, turpis turpis facilisis arcu, at gravida nisi purus at risus. Mauris dictum tristique orci, in faucibus enim rhoncus quis. ", "xd"]
            }
            break;
        case 2:
            global.aumento = 25;
            SpawnItem(5);
            with (npc) {
            	texto = ["texto do nivel 2!", "DX"]
            }
            break;
        case 3:
            npc = instance_create_layer(oPortal.x - 63, oPortal.y + 77, "Instances", oNPCShopping);
    }
    
}