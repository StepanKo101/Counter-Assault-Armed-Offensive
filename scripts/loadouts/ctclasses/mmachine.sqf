if (!local player) exitWith {};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;
removeVest player;
removeHeadgear player;

comment "Add weapons";
player addWeapon "LMG_Mk200_black_F";
player addPrimaryWeaponItem "200Rnd_65x39_cased_Box";
player addWeapon "hgun_Pistol_heavy_02_F";
player addHandgunItem "6Rnd_45ACP_Cylinder";

comment "Add containers";
player addVest "V_TacVest_blk";

comment "Add items to containers";
for "_i" from 1 to 3 do {player addItemToUniform "6Rnd_45ACP_Cylinder";};
player addItemToVest "200Rnd_65x39_cased_Box";
player addHeadgear "H_PASGT_basic_black_F";

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Средний пулемёт<br/>Револьвер<br/>Броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";