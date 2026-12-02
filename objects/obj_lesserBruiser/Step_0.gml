x = obj_BattleController.battleGrid[xCord,yCord].pId.x
y = obj_BattleController.battleGrid[xCord,yCord].pId.y+12
obj_BattleController.battleGrid[xCord,yCord].entity = id
obj_BattleController.battleGrid[xCord,yCord].occupied = true
depth = obj_BattleController.battleGrid[xCord,yCord].xCord * -1
if(obj_BattleController.loadComplete==true)
{	
	
	
	
	if(ap<=0&&global.activeCombatant!=id)
	{
		ap = apMax
	}
	if(ap<=0&&global.activeCombatant==id){
		passTurn()
	}

	
	if(global.activeCombatant == id)
	{	
		instance_deactivate_object(ui_BattleMenu0)
		instance_deactivate_object(ui_BattleMenuButton0)
		instance_deactivate_object(ui_MagicMenu0)
		instance_deactivate_object(ui_MagicMenuButton0)
		if(actionState = "down"){
		ap = 0
		hp = -1
		passTurn()
		}
		else if(hp<=0){
			ap = 0
			actionState = "down"
			hp = -1
			passTurn()
			exit
		}
		//action states
		//switch(actionState)
	}
}