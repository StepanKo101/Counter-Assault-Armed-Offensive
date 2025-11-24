/*
This script is designed to unclutter other scripts and to update tasks to notify players about winning side.
It also supposed to fire nextMatch or end the match if one side got enough points to achieve total victory.
*/

//"CTwonMatch.sqf started" remoteExec ["systemChat", 0];

//score incrementer
_tempValue = missionNamespace getVariable ["CTscore", 0];
missionNamespace setVariable ["CTscore", _tempValue + 1, true];

//disable timer.sqf if it's still running
missionNamespace setVariable ["roundEnded", true, true]; // set roundEnded to true for everyone

//updating tasks and restarting the round
if (CTscore < 13) then {
	["CTtask", "CREATED", false] remoteExec ["BIS_fnc_taskSetState", 0];
	["CTwin", "SUCCEEDED", true] remoteExec ["BIS_fnc_taskSetState", 0];
	["Tlose", "FAILED", true] remoteExec ["BIS_fnc_taskSetState", 0];
	["scripts\matchflow\nextMatch.sqf"] remoteExec ["execVM", 2]; //2 means only on server
};

//this is a code block that checks if the side has enough point to achieve total victory
if (CTscore == 13) then {
	["Контр-террористы победили!", true, true, true, true] remoteExec ["BIS_fnc_endMission", west];
	["Контр-террористы победили!", false, true, true, true] remoteExec ["BIS_fnc_endMission", east];
};

//a tie
if (CTscore == 12 && Tscore == 12) then {
	["Ничья", false, true, true, false] remoteExec ["BIS_fnc_endMission", -2]; //-2 means all sides
};

//"CTwonMatch.sqf ended" remoteExec ["systemChat", 0];