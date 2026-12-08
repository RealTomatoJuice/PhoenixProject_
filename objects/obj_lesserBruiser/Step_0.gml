x = obj_BattleController.battleGrid[xCord,yCord].pId.x
y = obj_BattleController.battleGrid[xCord,yCord].pId.y+12
obj_BattleController.battleGrid[xCord,yCord].entity = id
obj_BattleController.battleGrid[xCord,yCord].occupied = true
depth = obj_BattleController.battleGrid[xCord,yCord].xCord * -1


if(obj_BattleController.loadComplete==true)
{		
	if(ap<apMax&&global.activeCombatant!=id)
	{
		instance_activate_object(ui_BattleMenu0)
		instance_activate_object(ui_BattleMenuButton0)
		ap = apMax;
		actionState = "idle"
	}
	
	if(ap<=0&&global.activeCombatant==id){
		instance_activate_object(ui_BattleMenu0)
		instance_activate_object(ui_BattleMenuButton0)
		passTurn();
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
        
        target ??= Get_Target_Dis_Closest(xCord,yCord)
		
		if(target.actionState=="down"||target==undefined){
            target = Get_Target_Dis_Closest(xCord,yCord)
        }
		
		if(alarm[1]==-1){
			show_debug_message("Alarm set")
			alarm[1] = 10
		}
		//negative means go up/left, positive means go down/right
		xDis = target.xCord - xCord
		yDis = target.yCord - yCord

		
		
	}
}