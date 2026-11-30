extends Object
class_name GameConstants


enum AbilityArgument{
	TARGET_TYPE,
	AMOUNT,
	GEOMETRY_SHAPE,
	JP_COST,
	NAME,
	DESCRIPTION,
	MANA_COST
}



enum target_type{
	NONE,
	SINGLE,
	MULTI,
	AREA,
	GLOBAL
}



enum stat_modifier{
	FLAT,
	MULT
}


enum StatName{
	SPEED,
	NONE,
	HP,
	HP_COST,
	MANA,
	MANA_COST,
	STR,
	DEX,
	CON,
	INT,
	WIS,
	CHA,
	EXP,
	EXP_COST,
	JP_MODIFIERS,
	JP,
	JP_COST,
	AMOUNT
}

enum GameState{
	MENU,
	ROASTER,
	WORLD_MAP,
	BATTLE,
	SHOP
}
