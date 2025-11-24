//Makes joined players frozen

systemChat "initPlayerLocal.sqf started";

waitUntil {!isNull player}; // Wait until the player object is ready

if (missionNamespace getVariable ["frozen", false]) then {
    player enableSimulation false;
};

systemChat "initPlayerLocal.sqf ended";