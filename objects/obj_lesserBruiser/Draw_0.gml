if(actionState == "down"){
	draw_set_alpha(0.3)
}
var _tgtPan = instance_place(mouse_x,mouse_y,obj_PanelArray)
if(_tgtPan!=undefined){
	draw_text(mouse_x,mouse_y-16,global.targetPanel.xCord)
	draw_text(mouse_x,mouse_y,global.targetPanel.yCord)
}

if(obj_BattleController.loadComplete==true){
	if(global.activeCombatant==id){
		draw_sprite_ext(Sprite11,image_index,x,y,1,1,0,c_green,1)
		//draw_text(x,y-22,"AP : "+ string(ap) + "/" + string(apMax))
		//draw_text(camera_get_view_x(obj_BattleController.combatCamera),camera_get_view_y(obj_BattleController.combatCamera),"actionState : " + actionState)
		//draw_text(camera_get_view_x(obj_BattleController.combatCamera),camera_get_view_y(obj_BattleController.combatCamera)+12,"xDis : " + string(xDis))
		//draw_text(camera_get_view_x(obj_BattleController.combatCamera),camera_get_view_y(obj_BattleController.combatCamera)+24,"yDis : " + string(yDis))
		if(actionState=="melee"){
			draw_text(camera_get_view_x(obj_BattleController.combatCamera),camera_get_view_y(obj_BattleController.combatCamera)+36,"First Melee Target: " + string(targetArray[0].object_index))
		}
	}
	else{
		draw_self()
		draw_set_alpha(0.7)
		draw_rectangle_colour(x-12,y-42,x-12+((hp/hpMax)*60),y-36,c_red,c_red,c_yellow,c_yellow,false)
	}
	
}
draw_set_alpha(1)