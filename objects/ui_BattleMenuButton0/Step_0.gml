switch(state){
	
	case("melee"):
		x = origin.x + 32
		y = origin.y + 16
		
		if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)){
			global.activeCombatant.actionState = "melee"
			show_debug_message("actionState changed")
		}
	break;
	
	case("gun"):
		x = origin.x + 96
		y = origin.y + 16
		if(global.activeCombatant.gun != undefined){
			if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)){
				global.activeCombatant.actionState = "gun"
				show_debug_message("actionState changed")
			}
		}
	break;
	
	case("magic"):
		x = origin.x + 160
		y = origin.y + 16
		if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)){
			global.activeCombatant.actionState = "magic"
			show_debug_message("actionState changed")
		}
	break;
	
	case("guard"):
		x = origin.x + 224
		y = origin.y + 16
		if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)&&confirm==false){
			instance_deactivate_object(ui_BattleMenuButton0)
			instance_activate_object(self)
			confirm = true
			show_debug_message("actionState changed")
		}
		else if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)&&confirm==true){
			global.activeCombatant.actionState = "guard"
			confirm = false
		}
		else if(mouse_check_button_pressed(mb_right)){
			global.activeCombatant.actionState = "idle"
			confirm = false
			instance_activate_object(ui_BattleMenuButton0)
		}
		
		
	break;
	
	case("pass"):
		x = origin.x + 288
		y = origin.y + 16
		if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)&&confirm==false){
			instance_deactivate_object(ui_BattleMenuButton0)
			instance_activate_object(self)
			confirm = true
			show_debug_message("actionState changed")
		}
		else if(position_meeting(mouse_x,mouse_y,self)&&mouse_check_button_pressed(mb_left)&&confirm==true){
			global.activeCombatant.actionState = "pass"
			confirm = false
		}
		else if(mouse_check_button_pressed(mb_right)){
			global.activeCombatant.actionState = "idle"
			instance_activate_object(ui_BattleMenuButton0)
			confirm = false
		}
	break;
}