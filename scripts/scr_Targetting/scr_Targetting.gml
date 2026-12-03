function Get_Target_Dis_Rand(_xCord,_yCord){
	for(var _i = 0 ; _i < instance_number(obj_partyParent) ; _i++){
		
		var _distCalc = {
			totalDis : (_xDis + _yDis),
			reference : instance_find(obj_partyParent,_i)
		}
		randWeight += _distCalc.totalDis
		_randomRange[_i] = _distCalc
	}
	var _sortByWeight = function(_current,_next){
		return sign(_next.totalDis - _current.totalDis)	
	}
	
	array_sort(_randomRange,_sortByWeight)
	_returnVal = irandom_range(0,randWeight)
	var _i = 0
	while(_i < instance_number(obj_partyParent)){
		if(randWeight < _randomRange[_i].totalDis){
			return _randomRange[_i].reference
		}
	}
}

function Get_Target_Str(){
	
}