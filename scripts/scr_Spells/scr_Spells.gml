function SpellPhasmShell(_validRange){
	for(var _i = 0 ; _i < array_length(_validRange) ; _i++){
		if(_validRange[_i].object_index!=obj_partyParent){
			_validRange[_i].hp -= 40*(global.activeCombatant.spi/25+1)*(global.activeCombatant.mnd/50+1)
		}
	}
	audio_play_sound(Sound5,1,false,12)
}

function SpellProtrude(_validRange){
	for(var _i = 1 ; _i < array_length(_validRange) ; _i++){
		_validRange[_i].panelState = "wall" 
		_validRange[_i].occupied = true
	}
}

function SpellLsrHeal(_validRange){
	for(var _i = 1 ; _i < array_length(_validRange) ; _i++){
		_validRange[_i].hp += ((_validRange[_i].hpMax/100)*25)
	}
}