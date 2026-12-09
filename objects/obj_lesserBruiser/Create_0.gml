randomise()
global.targetPanel = obj_PanelArray
xCord = irandom_range(1,14)
yCord = irandom_range(1,14)
obj_BattleController.battleGrid[xCord,yCord].entity = id;
obj_BattleController.battleGrid[xCord,yCord].occupied = true;
depth = 1
deactivate = false
target = undefined
tgtInd = 0
targetArray = EntityCheckRangeSquare(xCord-1,yCord-1,xCord+1,yCord-1,obj_PartyParent)
alarm[11] = 3

//test block to randomly generate stats

up = "W"
down = "S"
left = "A"
right = "D"

str = irandom_range(10,20);
vig = irandom_range(10,20);
spi = irandom_range(10,11);
mnd = irandom_range(10,20);
agi = irandom_range(10,11);
lck = irandom_range(10,20);

//test block to generate stats from base attributes

apMax = round((vig+agi)/15) + 4;
hpMax = vig*2 + round(mnd*1.2) + round(str*1.05) + 150;
hp = hpMax
critChance = lck/10;
spMax = 100
sp = spMax
meleeApCost = 3
ap = apMax

//test block to generate equipment

var _empty = {
	name : "none"
}

for(var _i = 0 ; _i < 12 ; _i++){
	spells[_i] = _empty
}

actionState = "idle"





