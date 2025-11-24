/*
If it says "works" then don't touch it.
If it says "Must work" then test is needed.
*/

// robustness. Works
if (!isServer) exitWith {};

//"restart.sqf started" remoteExec ["systemChat", 0];

// Freeze again. Works
missionNamespace setVariable ["frozen", true, true]; // frozen to true for everyone
{
    [_x, false] remoteExec ["enableSimulation", _x];
} forEach allPlayers; // Disable sim for everyone now. Executed locally on every client

//random respawn. Works
_randomWestSpawn = selectRandom ["respawn_west__1", "respawn_west__2", "respawn_west__3", "respawn_west__4", "respawn_west__5", "respawn_west__6", "respawn_west__7", "respawn_west__8", "respawn_west__9"];
_randomEastSpawn = selectRandom ["respawn_east__1", "respawn_east__2", "respawn_east__3", "respawn_east__4", "respawn_east__5", "respawn_east__6", "respawn_east__7", "respawn_east__8", "respawn_east__9"];
{
    _x setPos (getMarkerPos [_randomWestSpawn, true])
    } forEach units CT;
{
    _x setPos (getMarkerPos [_randomEastSpawn, true])
} forEach units T;

//healing. Works
{
    [_x] remoteExec ["ace_medical_treatment_fnc_fullHealLocal", _x];
} forEach allPlayers; // works so far

//spawn bomb for terrorists. Works 
if (isServer) then {
    bombGuy = selectRandom (units T);
    [bombGuy, "B_CivilianBackpack_01_Everyday_Black_F"] remoteExec ["addBackpack", bombGuy, true];
    [bombGuy, "SatchelCharge_Remote_Mag"] remoteExec ["addItem", bombGuy, true];
    "You have the bomb." remoteExec ["systemChat", bombGuy]; //tells the chosen guy that he has the bomb
};

//round incrementer. Works
_tempMatchValue = missionNamespace getVariable ["matchCount", 0];
missionNamespace setVariable ["matchCount", _tempMatchValue + 1, true]; //true = broadcast

//enable shop. Works
missionNamespace setVariable ["shopActive", true, true];
["scripts\loadouts\shop.sqf"] remoteExec ["execVM", 0]; //0 = all players

//15 sec countdown before match starts. Works
["match30", "ASSIGNED", true] remoteExec ["BIS_fnc_taskSetState", 0]; // 'true' means also update task for JIP players
uiSleep 5;
["match20", "ASSIGNED", true] remoteExec ["BIS_fnc_taskSetState", 0]; //0 = all players
uiSleep 5;
["match10", "ASSIGNED", true] remoteExec ["BIS_fnc_taskSetState", 0];
uiSleep 5;

//re-enable main task globally (for every player). Works
["CTtask", "ASSIGNED", true] remoteExec ["BIS_fnc_taskSetState", 0]; 
["Ttask", "ASSIGNED", true] remoteExec ["BIS_fnc_taskSetState", 0];

//starts timer script. Not tested
["scripts\matchflow\timer.sqf"] remoteExec ["execVM", 2];

//give player control back. Works
missionNamespace setVariable ["frozen", false, true]; // Set the global var
{
    [_x, true] remoteExec ["enableSimulation", _x];
} forEach allPlayers; // Disable sim for everyone now. Executed locally on every client

//disable shop (debug 1sec, default 10sec). Works
uiSleep 10;
missionNamespace setVariable ["shopActive", false, true];// robustness

//"restart.sqf done executing" remoteExec ["systemChat", 0];