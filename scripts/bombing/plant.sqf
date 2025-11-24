/*

This script is called locally by player who wants to plant the bomb.

*/

//systemChat "plant.sqf starting.";

if ([player,  "SatchelCharge_Remote_Mag"] call BIS_fnc_hasItem && side player == east && !isArmed) then 
{
	player addAction ["Заложить бомбу", 
		{ [3.2, [], 
		{Hint "Бомба заложена.";  
		missionNamespace setVariable ["isArmed", true, true];  			   	// isArmed now true and everyone knows
		[player, "SatchelCharge_Remote_Mag"] remoteExec ["removeItem", 0];
		[player, "B_CivilianBackpack_01_Everyday_Black_F"] remoteExec ["removeItem", 0]; 	// 0 means everyone and server
		missionNamespace setVariable ["bombPlace",  getPosATL player, true]; 		// aux variable
		["scripts\bombing\serverBomb.sqf"] remoteExec ["execVM", 2];		// ask server to run serverBomb.sqf
		}, 
		{hint "Закладка отменена."}, "Закладываю бомбу..."] 
		call ace_common_fnc_progressBar; },
		nil, // no args
		1.5, // priority
		true, // show window
		true, // hide on use
		"", // shortcut
		"!isArmed", // condition ()
		3, // distance
		false, // add this action to unconscious?
		"", // nothing
		""];		
};

//systemChat "plant.sqf ending";