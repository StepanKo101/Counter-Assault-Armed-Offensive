if (!local player) exitWith {};

//this part of code makes sure bomb bearer gets his bomb back
private _hadBomb = false;

if ([player, "SatchelCharge_Remote_Mag"] call BIS_fnc_hasItem) then
{
	_hadBomb = true;
};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;

player addWeapon "sgun_HunterShotgun_01_sawedoff_F";
player addPrimaryWeaponItem "ACE_2Rnd_12Gauge_Pellets_No0_Buck";

for "_i" from 1 to 4 do {player addItemToVest "ACE_2Rnd_12Gauge_Pellets_No0_Buck";};
for "_i" from 1 to 5 do {player addItemToVest "2Rnd_12Gauge_Slug";};
player addItemToVest "HandGrenade";

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Обрез<br/>Осколочная<br/>Без брони";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";