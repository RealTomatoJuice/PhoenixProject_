spellArray[0] = {
	name: "Phasm Shell",
	sp : 40,
	ap : 5,
	useRangeFinder : true,
	useRangeFinderWall : false,
	xrange : 2,
	yrange : 2,
    checkedObject : obj_enemyParent,
	magicFunction : SpellPhasmShell
}
spellArray[1] = {
	name: "Protrude",
	sp : 40,
	ap : 6,
	xrange : 0,
	yrange : 6,
	useRangeFinder : false,
	useRangeFinderWall : true,
    checkedObject : undefined,
	magicFunction : SpellProtrude
}
spellArray[2] = {
	name: "Lsr. Heal",
	sp : 60,
	ap : 4,
	xrange : 1,
	yrange : 1,
	useRangeFinder : true,
	useRangeFinderWall : false,
    checkedObject : obj_partyParent,
	magicFunction : SpellLsrHeal
}