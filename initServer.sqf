//"restart.sqf started" remoteExec ["systemChat", 0]; // 0 = all players

missionNamespace setVariable ["frozen", true, true]; // parameters are: name, value, isPublic?
missionNamespace setVariable ["isArmed", false, true]; // the bomb
missionNamespace setVariable ["defused", false, true]; // the defused state
missionNamespace setVariable ["exploded", false, true]; // the exploded state
missionNamespace setVariable ["shopActive", false, true];
missionNamespace setVariable ["bomb", "", true];
missionNamespace setVariable ["Tscore", 0, true];
missionNamespace setVariable ["CTscore", 0, true];
missionNamespace setVariable ["matchCount", 0, true];
missionNamespace setVariable ["bombPlace", [0,0,0], true];
missionNamespace setVariable ["roundEnded", false, true]; // to prevent multiple round end triggers
missionNamespace setVariable ["frozen", true, true]; // change frozen to true for everyone
{
    [_x, false] remoteExec ["enableSimulation", _x];
} forEach allPlayers; // Disable sim for everyone now. Executed locally on every client

// player will be local to server host thus only he can start up the game
player addAction ["Start the game", {
    ["scripts\matchflow\restart.sqf"] remoteExec ["execVM", 2]; // 2 means execute on server only
}]; //2 means execute on server only

//white