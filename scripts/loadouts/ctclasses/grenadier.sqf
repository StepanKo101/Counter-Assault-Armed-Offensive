if (!local player) exitWith {};

removeAllWeapons player;
removeAllItems player;
removeAllAssignedItems player;
removeVest player;
removeHeadgear player;

comment "Add weapons";
player addWeapon "arifle_MX_GL_Black_F";
player addPrimaryWeaponItem "muzzle_snds_H";
player addPrimaryWeaponItem "acc_pointer_IR";
player addPrimaryWeaponItem "optic_MRCO";
player addPrimaryWeaponItem "100Rnd_65x39_caseless_black_mag";
player addPrimaryWeaponItem "1Rnd_HE_Grenade_shell";
player addWeapon "hgun_Pistol_heavy_01_F";
player addHandgunItem "muzzle_snds_acp";
player addHandgunItem "acc_flashlight_pistol";
player addHandgunItem "optic_MRD_black";
player addHandgunItem "11Rnd_45ACP_Mag";

comment "Add containers";
player addVest "V_PlateCarrier1_blk";

comment "Add items to containers";
for "_i" from 1 to 3 do {player addItemToUniform "11Rnd_45ACP_Mag";};
for "_i" from 1 to 5 do {player addItemToVest "1Rnd_HE_Grenade_shell";};
for "_i" from 1 to 2 do {player addItemToVest "100Rnd_65x39_caseless_black_mag";};
player addItemToVest "ACE_CTS9";
player addHeadgear "H_HelmetSpecO_blk";

comment "добавь parseText для поддержки формататирования как в ХТМЛ.";
hint parseText "<t size='1.2'>СНАРЯЖЕНИЕ</t><br/>Автоматическая винтовка с ГП<br/>Пистолет<br/>5хПодствольная граната<br/>Флешка<br/>Тяжёлая броня";
comment "Две линии ниже нужны для того, чтобы хинт не висел год. Через 8 секунд он заменится пустым беззвучным хинтом";
sleep 8;
hintSilent "";