// Geração de itens
function SpawnItem(_count = 1){
    repeat (_count) {
        var _newR = global.raio + global.aumento;
        var _len = random_range(_newR, _newR * 2.5)
        var _dir = random_range(0, 360);
        var _xFinal = _len * dcos(_dir);
        var _yFinal = _len * dsin(_dir);
        var _item = instance_create_layer((x + _xFinal), (y + _yFinal), "Instances", oItem);
    }
}

function SpawnAnimation(_valorFinal, _amplitude, _angulo){
    return _valorFinal + (_amplitude * dsin(_angulo));
}

function Dialogue() constructor {
    
    _dialogs = [];
    
    function add(_spr, _msg){
        array_push(_dialogs, {
            sprite: _spr,
            message: _msg,
        });
    }
    
    function pop(){
        var _t = array_first(_dialogs);
        array_delete(_dialogs, 0, 1);
        
        return _t;
    }
    
    function count(){
        return array_length(_dialogs);
    }
}