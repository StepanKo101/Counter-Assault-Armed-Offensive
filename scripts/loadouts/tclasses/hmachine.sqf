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
player addWeapon "MMG_01_tan_F";
player addPrimaryWeaponItem "ACE_muzzle_mzls_93mmg";
player addPrimaryWeaponItem "acc_pointer_IR";
player addPrimaryWeaponItem "150Rnd_93x64_Mag";
player addPrimaryWeaponItem "bipod_02_F_hex";
player addWeapon "hgun_ACPC2_F";
player addHandgunItem "ACE_muzzle_mzls_smg_01";
player addHandgunItem "acc_flashlight_pistol";
player addHandgunItem "9Rnd_45ACP_Mag";

comment "Add containers";
player addVest "V_CarrierRigKBT_01_light_Olive_F";

comment "Add items to containers";
for "_i" from 1 to 3 do {player addItemToUniform "9Rnd_45ACP_Mag";};
player addItemToVest "150Rnd_93x64_Mag";
player addItemToVest "ACE_CTS9";
player addItemToVest "HandGrenade";
player addHeadgear "H_HelmetAggressor_cover_F";

//actually giving the bomb back. Works!
if (_hadBomb) then {
	player addItem "SatchelCharge_Remote_Mag";
	_hadBomb = false;
} else {
	_hadBomb = false;
};

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Тяжёлый пулемёт<br/>ПМ<br/>Осколочная<br/>Флешка<br/>Тяжёлая броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";