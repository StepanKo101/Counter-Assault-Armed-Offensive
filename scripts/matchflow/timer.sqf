/*
This should be an easy script describing the round timer.
Rules:
		timer ends == CT win 
		timer resets on round restart.
		bomb planted == timer no longer needed.
		win by slaughter == timer no longer needed.
*/

//robustness
if (!isServer) exitWith {};

systemChat "Timer started.";

// 115 seconds timer (playtest 90sec)
for "_i" from 1 to 115 do {
	if (!(missionNamespace getVariable "isArmed") || !(missionNamespace getVariable "roundEnded")) then {
		uiSleep 1;
		//systemChat format ["%1", _i];
	};
};

//Debug line	
if (missionNamespace getVariable "isArmed") then 
{
	systemChat "Countdown stopped: Bomb planted.";
};	

//give win for ct
if (!(missionNamespace getVariable "isArmed")) then 
{
	["scripts\matchflow\CTwonMatch.sqf"] remoteExec ["execVM", 2];
};

