objetivo = 1;
inventario = 0;

lvlUP = false;

// Safe area
global.raio = 0;
raioVisual = 0;
safeArea = false;

instance_create_depth(x + 300, y - 30, depth, oItem);

show_debug_message($"X:{x}\nY:{y}")
