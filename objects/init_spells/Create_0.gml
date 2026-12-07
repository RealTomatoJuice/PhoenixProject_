spellArray[0] = {
	name: "Phasm Shell",
	sp : 40,
	ap : 5,
	useRangeFinder : true,
	useRangeFinderWall : false,
	xrange : 2,
	yrange : 2,
    checkedObject : obj_CombatantParent,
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