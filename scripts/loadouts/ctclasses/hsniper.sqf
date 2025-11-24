if (!local player) exitWith {};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;
removeVest player;
removeHeadgear player;

comment "Add weapons";
player addWeapon "srifle_GM6_F";
player addPrimaryWeaponItem "optic_SOS";
player addPrimaryWeaponItem "ACE_5Rnd_127x99_API_Mag";
player addWeapon "hgun_Pistol_heavy_01_F";
player addHandgunItem "muzzle_snds_acp";
player addHandgunItem "acc_flashlight_pistol";
player addHandgunItem "optic_MRD_black";
player addHandgunItem "11Rnd_45ACP_Mag";

comment "Add containers";
player addVest "V_PlateCarrier1_blk";

comment "Add items to containers";
for "_i" from 1 to 2 do {player addItemToUniform "11Rnd_45ACP_Mag";};
player addItemToVest "11Rnd_45ACP_Mag";
for "_i" from 1 to 6 do {player addItemToVest "5Rnd_127x108_Mag";};
player addItemToVest "HandGrenade";
player addItemToVest "ACE_CTS9";
player addHeadgear "H_HelmetSpecO_blk";

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Крупнокалиберная снайперская винтовка<br/>Пистолет<br/>Осколочная<br/>Флешка<br/>Тяжёлая броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";