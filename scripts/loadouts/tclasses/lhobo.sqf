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

comment "Add weapons";
player addWeapon "sgun_HunterShotgun_01_F";
player addPrimaryWeaponItem "2Rnd_12Gauge_Slug";
player addWeapon "hgun_Pistol_heavy_02_F";
player addHandgunItem "6Rnd_45ACP_Cylinder";

comment "Add items to containers";
player addItemToUniform "HandGrenade";
for "_i" from 1 to 4 do {player addItemToVest "6Rnd_45ACP_Cylinder";};
for "_i" from 1 to 8 do {player addItemToVest "2Rnd_12Gauge_Slug";};

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Двустволка<br/>Револьвер<br/>Осколочная<br/>Без брони";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";