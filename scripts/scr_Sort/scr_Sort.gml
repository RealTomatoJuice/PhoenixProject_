function turnSort(_current,_next){
	//sort turn order functionw
	return sign(_next.agi - _current.agi);
}

function passTurn(){
	
	if(global.turnCount>=array_length(obj_BattleController.turnOrder)-1)
		{
			global.turnCount = 0
		}
		else
		{
			global.turnCount ++
		}	
		
}