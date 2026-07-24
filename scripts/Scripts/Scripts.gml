function SpawnItem(){
    var _newR = global.raio + 50;
    var _len = random_range(_newR, _newR * 1.5)
    var _dir = random_range(0, 360);
    var _xFinal = _len * dcos(_dir);
    var _yFinal = _len * dsin(_dir);
    instance_create_layer((x + _xFinal), (y + _yFinal), "Instances", oItem);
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