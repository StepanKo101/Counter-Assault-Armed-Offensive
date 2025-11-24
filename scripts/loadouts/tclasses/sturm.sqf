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
removeVest player;
removeHeadgear player;

comment "Add weapons";
player addWeapon "arifle_AKS_F";
player addPrimaryWeaponItem "30Rnd_545x39_Mag_Tracer_F";
player addWeapon "hgun_Pistol_01_F";
player addHandgunItem "10Rnd_9x21_Mag";

comment "Add containers";
player addVest "V_TacVest_khk";

comment "Add items to containers";
for "_i" from 1 to 3 do {player addItemToUniform "10Rnd_9x21_Mag";};
player addItemToVest "ACE_CTS9";
player addItemToVest "HandGrenade";
for "_i" from 1 to 5 do {player addItemToVest "30Rnd_545x39_Mag_Tracer_F";};
player addHeadgear "H_HelmetB_black";

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Автоматический карабин<br/>ПМ<br/>Флешка<br/>Осколочная<br/>Броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";