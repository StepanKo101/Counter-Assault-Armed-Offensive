/*

This script is supposed to be run by server only.
It should spawn a physical bomb object at the place where player planted the bomb and broadcast it to everyone.

*/

// robustness. Works
if (!isServer) exitWith {};

//systemChat "serverBomb.sqf starting.";

bomb = createVehicle ["jbad_canister", missionNamespace getVariable "bombPlace", [], 0, "CAN_COLLIDE"]; // creates the bomb object
waitUntil { !isNull bomb }; // wait until bomb is created
missionNamespace setVariable ["bomb", bomb, true]; // broadcast bomb object to everyone
_bomb = bomb;
//_bomb setVehicleVarName "tempBomb"; // I am not sure if I need this. But I read somewhere that it is useful for network syncing
//missionNamespace setVariable ["bomb", _bomb, true]; // broadcast bomb object to everyone
["scripts\bombing\tick.sqf"] remoteExec ["execVM", 2]; // 2 means server only
bomb addAction [
		"Обезвредить бомбу",
		{       //ace_common_fnc_progressBar
			[5, //time
			[], //args. Leave empty, no problem.
			{
				missionNamespace setVariable ["isArmed", false];
				missionNamespace setVariable ["defused", true];
				player sideChat "Бомба обезврежена!";
				deleteVehicle bomb;
				["scripts\matchflow\CTwonMatch.sqf"] remoteExec ["execVM", 2];
			}, //code run on finish
			{
				hint "Обезвреживание прервано";
			}, //code run on failure
			"Обезвреживание в процессе"//title (what is written on progress bar)
			] call ace_common_fnc_progressBar; // do I need ";" here?
		},      //code to execute
		nil,    //no args
		1.5,    //default priority
		true,   //show Window?
		false,   //hideOnUse?
		"",     //don't bother here. It is a shortcut or whatever
		"(side player == east) && (missionNamespace getVariable ['isArmed', false])", //condition. 
		1.3,      //distance for action to appear
		false,  //add this action to unconscious?
		"",     //nothin
		""      //nothin 2
	];

//systemChat "serverBomb.sqf done executing.";