if (!local player) exitWith {};

//this part of code makes sure bomb bearer gets his bomb back
private _hadBomb = false;

if ([player, "SatchelCharge_Remote_Mag"] call BIS_fnc_hasItem) then
{
	_hadBomb = true;
};

// Remove existing items
removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;

player addWeapon "hgun_ACPC2_F";
player addHandgunItem "muzzle_snds_acp";
player addHandgunItem "9Rnd_45ACP_Mag";

for "_i" from 1 to 5 do {player addItemToVest "9Rnd_45ACP_Mag";};
player addItemToVest "ACE_CTS9";

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

// добавь parseText для поддержки формататирования как в ХТМЛ.
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Пистолет<br/>Флешка<br/>Без брони";
// Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом
sleep 8;
hintSilent "";