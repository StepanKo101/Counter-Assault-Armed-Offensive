/*
This script is designed to unclutter other scripts and to update tasks to notify players about winning side.
It also supposed to fire nextMatch or end the match if one side got enough points to achieve total victory.
*/

//"TwonMatch.sqf started" remoteExec ["systemChat", 0];

//Tscore incrementer
_tempValue = missionNamespace getVariable ["Tscore", 0];
missionNamespace setVariable ["Tscore", _tempValue + 1, true];

//disable timer.sqf if it's still running
missionNamespace setVariable ["roundEnded", true, true]; // set roundEnded to true for everyone

//this code block removes the bomb if it still exists after round end
//_bomb = missionNamespace getVariable "bomb";
//deleteVehicle _bomb;

//updating tasks and restarting the round
if (Tscore < 13) then {
	["Ttask", "CREATED", false] remoteExec ["BIS_fnc_taskSetState", 0];
	["Twin", "SUCCEEDED", true] remoteExec ["BIS_fnc_taskSetState", 0];
	["CTlose", "FAILED", true] remoteExec ["BIS_fnc_taskSetState", 0];
	["scripts\matchflow\nextMatch.sqf"] remoteExec ["execVM", 2]; //2 means only on server
};

//this is a code block that checks if the side has enough point to achieve total victory
if (Tscore == 13) then {
	["Террористы победили!", true, true, true, true] remoteExec ["BIS_fnc_endMission", east];
	["Террористы победили!", false, true, true, true] remoteExec ["BIS_fnc_endMission", west];
};

//a tie
if (CTscore == 12 && Tscore == 12) then {
	["Ничья", false, true, true, false] remoteExec ["BIS_fnc_endMission", -2]; //-2 means all sides
};

//"TwonMatch.sqf ended" remoteExec ["systemChat", 0];