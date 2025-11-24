if (!local player) exitWith {};

//this part of code makes sure bomb bearer gets his bomb back
if ([player, "SatchelCharge_Remote_Mag"] call BIS_fnc_hasItem;)
{
	execVM "preserveBomb.sqf";
};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;
removeVest player;
removeHeadgear player;

comment "Add weapons";
player addWeapon "srifle_DMR_04_F";
player addPrimaryWeaponItem "optic_SOS";
player addPrimaryWeaponItem "10Rnd_127x54_Mag";
player addPrimaryWeaponItem "bipod_03_F_blk";
player addWeapon "hgun_ACPC2_F";
player addHandgunItem "ACE_muzzle_mzls_smg_01";
player addHandgunItem "acc_flashlight_pistol";
player addHandgunItem "9Rnd_45ACP_Mag";

comment "Add containers";
player addVest "V_CarrierRigKBT_01_light_Olive_F";

comment "Add items to containers";
for "_i" from 1 to 3 do {player addItemToUniform "9Rnd_45ACP_Mag";};
player addItemToVest "ACE_CTS9";
player addItemToVest "HandGrenade";
for "_i" from 1 to 5 do {player addItemToVest "10Rnd_127x54_Mag";};
player addHeadgear "H_HelmetAggressor_cover_F";

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Крупнокалиберная снайперская винтовка<br/>Пистолет<br/>Осколочная<br/>Флешка<br/>Тяжёлая броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";