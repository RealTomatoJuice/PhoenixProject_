if(global.activeCombatant==id){
	
    
    
	switch(actionState){
		
		case("idle"):
			if(xDis > 1){
				obj_BattleController.battleGrid[xCord,yCord].entity = undefined
				obj_BattleController.battleGrid[xCord,yCord].occupied = false
				xCord ++
				ap--
				alarm[1] = 10
			}
			else if(xDis < -1){
				obj_BattleController.battleGrid[xCord,yCord].entity = undefined
				obj_BattleController.battleGrid[xCord,yCord].occupied = false
				xCord --
				ap--
				alarm[1] = 10
			}
			else if(yDis > 1){
				obj_BattleController.battleGrid[xCord,yCord].entity = undefined
				obj_BattleController.battleGrid[xCord,yCord].occupied = false
				yCord++
				ap--
				alarm[1] = 10
			}
			else if(yDis < -1){
				obj_BattleController.battleGrid[xCord,yCord].entity = undefined
				obj_BattleController.battleGrid[xCord,yCord].occupied = false
				yCord--
				ap--
				alarm[1] = 10
			}
			else{
				actionState = "melee"
				show_debug_message("switched to melee")
			}
		break;
		
		case("melee"):
            
    
			targetArray = EntityCheckRangeSquare(xCord-1,yCord-1,xCord+1,yCord+1,obj_PartyParent)
            
            if(tgtInd > array_length(targetArray)-1){
					tgtInd = 0;
            }
            
			if(ap>=3&&targetArray[tgtInd]!=0){
				show_debug_message("attack called")
				targetArray[tgtInd].hp -= round(40 + str*2)
				ap -= 3
				sp+=(15 * ((spi*10)/200))
				audio_play_sound(Sound3,1,false)
				if(sp>spMax){
					sp = spMax
				}
				tgtInd++
				alarm[1] = 10;
			}
			else if(hp<(hpMax/100)*30){
				actionState = "flee"
				alarm[1] = 0;
			}
			else{
				show_debug_message("pass called!")
				passTurn()
			}	
		break;
		
		case("flee"):
			var flee = irandom_range(0,1)
			
			if(flee == 0){
				show_debug_message("pass called!")
                obj_BattleController.battleGrid[xCord,yCord].entity = undefined
				obj_BattleController.battleGrid[xCord,yCord].occupied = false
				xCord -= sign(target.xCord - xCord);
			}
			else if (flee==1){
				obj_BattleController.battleGrid[xCord,yCord].entity = undefined
				obj_BattleController.battleGrid[xCord,yCord].occupied = false
                yCord -= sign(target.yCord - yCord);
			}
			else{
                
			}
			ap--
			
			if(ap>=1){
				alarm[1] = 10;
			}
			else{
				passTurn()
			}
		break;
	}
}

