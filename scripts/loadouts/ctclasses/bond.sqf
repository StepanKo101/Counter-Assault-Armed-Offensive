if (!local player) exitWith {};

comment "Remove existing items";
removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;

player addWeapon "hgun_ACPC2_F";
player addHandgunItem "muzzle_snds_acp";
player addHandgunItem "9Rnd_45ACP_Mag";

for "_i" from 1 to 5 do {player addItemToVest "9Rnd_45ACP_Mag";};
player addItemToVest "ACE_CTS9";

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Пистолет<br/>Флешка<br/>Без брони";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";