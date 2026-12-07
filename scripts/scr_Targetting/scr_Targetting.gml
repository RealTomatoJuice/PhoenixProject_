function Get_Target_Dis_Rand(_xCord,_yCord){
	
	var _sortByWeight = function(_current,_next){
		return sign(_next.totalDis - _current.totalDis)	
	}
    
    var _findParty[]
    
    for(var _i = 0 ; _i < instance_number(obj_partyParent) ; _i++){
        _findParty[_i] = instance_find(obj_partyParent,_i)
    }
    
    show_debug_message("FIND PARTY PRINTED HERE")
    show_debug_message(_findParty)
    
    var _deleteNull = function(_element,_index){
        return (_element.actionState != "down");
    }
    
    _findParty = array_filter(_findParty,_deleteNull)
    
	var randWeight = 0
	var _randomRange[]
	for(var _i = 0 ; _i < array_length(_findParty) ; _i++){
		
		var _xDis = _xCord - _findParty[_i].xCord;
		var _yDis = _yCord - _findParty[_i].yCord;
		
		var _distCalc = {
			totalDis : (abs(_xDis) + abs(_yDis)),
			reference : _findParty[_i]
		}
		randWeight += _distCalc.totalDis
		_randomRange[_i] = _distCalc
	}

	array_sort(_randomRange,_sortByWeight)
	var _returnVal = irandom_range(0,randWeight)
	var _cursor = 0
	for(var _i =0 ; _i < array_length(_findParty) ; _i++){
		if(_returnVal <= _randomRange[_i].totalDis+_cursor){
			return _randomRange[_i].reference
		}
		else{
			_cursor += _randomRange[_i].totalDis
			continue
		}
	}
}

function Get_Target_Dis_Closest(_xCord,_yCord){
    var _sortByDis = function(_current,_next){
        var _totalDisx1 = _current.xCord - xCord
        var _totalDisy1 = _current.yCord - yCord
        var _totalDisx2 = _next.xCord  - xCord
        var _totalDisy2 = _next.yCord - yCord
        
        var _totalDis1 = abs(_totalDisx1) + abs(_totalDisy1)
        var _totalDis2 = abs(_totalDisx2) + abs(_totalDisy2)
        
		return sign(_totalDis2 - _totalDis1)	
	}
    
    var _findParty[]
    
    for(var _i = 0 ; _i < instance_number(obj_partyParent) ; _i++){
        _findParty[_i] = instance_find(obj_partyParent,_i)
    }
    

    show_debug_message("FIND PARTY PRINTED HERE")
    show_debug_message(_findParty)
    
    var _deleteNull = function(_element,_index){
        return (_element.actionState != "down");
    }
    
    _findParty = array_filter(_findParty,_deleteNull)
    
    array_sort(_findParty,_sortByDis)
    show_debug_message(_findParty)
    
    return _findParty[0]
}

function Get_Target_Str(){
	
}