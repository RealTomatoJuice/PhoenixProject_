var _downedEnemies = 0
with(obj_EnemyParent){
    if(actionState==down){
        _downedEnemies ++
    }
    else{
    }
}

if(_downedEnemies>=instance_number(obj_EnemyParent)){
    room_instance_clear(rm_BattleZone)
    room_goto(rm_WinScreen)
}

var _downedParty = 0
with(obj_PartyParent){
    if(actionState==down){
        room_instance_clear(rm_BattleZone)
        _downedParty ++
    }
    else{
    }
}

if(_downedParty>=instance_number(obj_PartyParent)){
    room_goto(rm_GameOver)
}