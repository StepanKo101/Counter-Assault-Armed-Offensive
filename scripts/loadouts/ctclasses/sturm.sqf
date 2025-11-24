if (!local player) exitWith {};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;
removeVest player;
removeHeadgear player;

comment "Add weapons";
player addWeapon "arifle_MX_Black_F";
player addPrimaryWeaponItem "30Rnd_65x39_caseless_black_mag";
player addWeapon "hgun_Pistol_heavy_02_F";
player addHandgunItem "6Rnd_45ACP_Cylinder";

comment "Add containers";
player addVest "V_TacVest_blk";

comment "Add items to containers";
for "_i" from 1 to 3 do {player addItemToUniform "6Rnd_45ACP_Cylinder";};
player addItemToVest "ACE_CTS9";
player addItemToVest "HandGrenade";
for "_i" from 1 to 4 do {player addItemToVest "30Rnd_65x39_caseless_black_mag";};
player addHeadgear "H_PASGT_basic_black_F";

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Автоматическая винтовка<br/>Револьвер<br/>Флешка<br/>Осколочная<br/>Броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";