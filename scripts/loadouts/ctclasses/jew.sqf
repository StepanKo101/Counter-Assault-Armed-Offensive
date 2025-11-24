if (!local player) exitWith {};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;

player addWeapon "sgun_HunterShotgun_01_sawedoff_F";
player addPrimaryWeaponItem "ACE_2Rnd_12Gauge_Pellets_No0_Buck";

for "_i" from 1 to 4 do {player addItemToVest "ACE_2Rnd_12Gauge_Pellets_No0_Buck";};
for "_i" from 1 to 5 do {player addItemToVest "2Rnd_12Gauge_Slug";};
player addItemToVest "HandGrenade";

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Обрез<br/>Осколочная<br/>Без брони";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";