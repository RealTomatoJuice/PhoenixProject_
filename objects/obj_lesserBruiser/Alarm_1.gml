if(xDis > 0){
	xCord += 1
	ap--
	alarm[1] = 10
}
else if(xDis < 0){
	xCord -= 1
	ap--
	alarm[1] = 10
}
else if(yDis > 0){
	yCord++
	ap--
	alarm[1] = 10
}
else if(yDis < 0){
	yCord --
	ap--
	alarm[1] = 10
}
else{
	ap = 0
	passTurn()
}

