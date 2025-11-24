/*
This script is designed to unclutter other scripts and to prepare the battlefield for next match: 
remove shit laying on ground;
strip "dead" players from their gear;
heal players and teleport them to spawn;
set all tasks and variables to initial value;
*/

//"nextMatch.sqf started" remoteExec ["systemChat", 0];

//robustness
if (!isServer) exitWith {};

//give players some time to trophy stuff. Works (only if round ended with slaughter)
if (missionNamespace getVariable ["exploded", false] || missionNamespace getVariable ["defused", false]) then 
{
uiSleep 15;
};

//removes guns from "dead" player. Must work
{
    if (!(_x call ace_common_fnc_isAwake)) then { 
        // Execute the removal on the player's machine
        [_x] remoteExec ["removeAllWeapons", _x];
        [_x] remoteExec ["removeAllItems", _x]; 
        [_x] remoteExec ["removeAllAssignedItems", _x];
    };
} forEach allPlayers;

//removes bomb from player inventory if exists. Must work
{
    if ([_x, "SatchelCharge_Remote_Mag"] call BIS_fnc_hasItem) then { 
        [_x, "SatchelCharge_Remote_Mag"] remoteExec ["removeItem", _x];
    };
} forEach allPlayers;

//also remove backpack that holds the bomb
{
    if ([_x, "B_CivilianBackpack_01_Everyday_Black_F"] call BIS_fnc_hasItem) then { 
        [_x, "B_CivilianBackpack_01_Everyday_Black_F"] remoteExec ["removeItem", _x];
    };
} forEach allPlayers;

//This supposed to clean anything left lying on ground (gear, weapons, the bomb)
timeToClean = nearestObjects [[23388, 18827, 4], [
    "WeaponHolder", "WeaponHolderSimulated", 
    "GroundWeaponHolder", "Grenade", 
    "TimeBombCore", "BombCore", "MineCore"], 500, false];
deleteVehicle timeToClean;

/*  sets positions of everyone to their spawn and heals those, who survived, but were injured REDO RESPAWN WITH SELECTRANDOM
{   OLD AND DEPRECATED
    _x setPos (getMarkerPos ["respawn_west_2", true])
    } forEach units CT;

{
    _x setPos (getMarkerPos ["respawn_east_5", true])
} forEach units T;
*/

//sets all aux tasks to CREATED state so they could be reused again
[["CTlose", "CREATED", false], "BIS_fnc_taskSetState", true] remoteExec ["call", 0];
[["CTwin", "CREATED", false], "BIS_fnc_taskSetState", true] remoteExec ["call", 0];
[["Tlose", "CREATED", false], "BIS_fnc_taskSetState", true] remoteExec ["call", 0];
[["Twin", "CREATED", false], "BIS_fnc_taskSetState", true] remoteExec ["call", 0];
[["CTtask", "CREATED", false], "BIS_fnc_taskSetState", true] remoteExec ["call", 0];
[["Ttask", "CREATED", false], "BIS_fnc_taskSetState", true] remoteExec ["call", 0];

//resets variables
missionNamespace setVariable ["frozen", true, true]; // parameters are: name, value, isPublic?
missionNamespace setVariable ["isArmed", false, true]; // the bomb
missionNamespace setVariable ["defused", false, true]; // the defused state
missionNamespace setVariable ["exploded", false, true]; // the exploded state
missionNamespace setVariable ["shopActive", false, true];

//restarts match fresh
["scripts\matchflow\restart.sqf"] remoteExec ["execVM", 2];

//"nextMatch.sqf ended" remoteExec ["systemChat", 0];