/*
-IV calculation Equations-

Atk:

usr.CloneIam:AtkIV = ((usr.CloneIam:Atk - 5) * 100 / usr.CloneIam:Clonelevel) - 2 * usr.CloneIam:AtkBase - round(usr.CloneIam:AtkEV / 4)

Def:

usr.CloneIam:DefIV = ((usr.CloneIam:Def - 5) * 100 / usr.CloneIam:Clonelevel) - 2 * usr.CloneIam:DefBase - round(usr.CloneIam:DefEV / 4)

SpAtk:

usr.CloneIam:SpAtkIV = ((usr.CloneIam:SpAtk - 5) * 100 / usr.CloneIam:Clonelevel) - 2 * usr.CloneIam:SpAtkBase - round(usr.CloneIam:SpAtkEV / 4)

SpDef

usr.CloneIam:SpDefIV = ((usr.CloneIam:SpDef - 5) * 100 / usr.CloneIam:Clonelevel) - 2 * usr.CloneIam:SpDefBase - round(usr.CloneIam:SpDefEV / 4)

Spd

usr.CloneIam:SpdIV = ((usr.CloneIam:Spd - 5) * 100 / usr.CloneIam:Clonelevel) - 2 * usr.CloneIam:SpdBase - round(usr.CloneIam:SpdEV / 4)

Hp:

usr.CloneIam:HpIV = ((usr.CloneIam:Hp2 - usr.CloneIam:Clonelevel - 10) * 100 / usr.CloneIam:Clonelevel) - (2 * usr.CloneIam:HpBase) - round(usr.CloneIam:HpEV / 4)

*/

/*
-Exerience Gain Equation-

Against Wild Pokemon:

ExpGain = (64 * usr.CloneIam:Clonelevel) / 7

Against Triner Pokemon:

ExpGain= ((64 * usr.CloneIam:Clonelevel) * 1.5) / 7

*/

/*
-Damage Calculation-

Weakness Check example with Atk1:

if(PkmAgnstType == "Grass" && usr.CloneIam:Atk1Typ == "Fire")
	DmgWeakness = 4

	0.25, 0.5, 1, 2, or 4

Attack 1:

Dmg = ((((2 * usr.CloneIam:Clonelevel / 5 + 2) * usr.CloneIam:Atk * usr.CloneIam:Atk1Pwr / usr.CloneIam:Def) / 50) + 2) * DmgWeakness * rand(85,100) / 100

*/

/*

-EV Gain-

if(OpHighestEV == "Atk")
	usr.CloneIam:AtkEV += 1
if(OpHighestEV == "Def")
	usr.CloneIam:DefEV += 1
if(OpHighestEV == "SpDef")
	usr.CloneIam:SpDefEV += 1
if(OpHighestEV == "SpAtk")
	usr.CloneIam:SpAtkEV += 1
if(OpHighestEV == "Spd")
	usr.CloneIam:SpdEV += 1
if(OpHighestEV == "Hp")
	usr.CloneIam:HpEV += 1
*/