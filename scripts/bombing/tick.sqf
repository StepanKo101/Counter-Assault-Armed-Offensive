uiSleep 1.26; // wait a bit to make sure bomb is created and broadcasted
_bomb = missionNamespace getVariable "bomb"; // retrieves bomb object from missionNamespace

//creates beeping sound on plant site, ticking continues for 24+14.3+4+1.44=43.74 seconds.
for "_i" from 0 to 12 do {
	if (isArmed) then {
[_bomb, "ACE_Javelin_Locking"] remoteExec ["say3D", 0]; //0 means everyone
uiSleep 2;
	}
};

for "_i" from 0 to 11 do {
	if (isArmed) then {
[_bomb, "ACE_Javelin_Locking"] remoteExec ["say3D", 0];
uiSleep 1.3;
	}
};

for "_i" from 0 to 8 do {
	if (isArmed) then {
[_bomb, "ACE_Javelin_Locking"] remoteExec ["say3D", 0];
uiSleep 0.5;
	}
};

for "_i" from 0 to 12 do {
	if (isArmed) then {
[_bomb, "ACE_Javelin_Locking"] remoteExec ["say3D", 0];
uiSleep 0.12;
	}
};

//explosion
if (isArmed && !defused) then {
	deleteVehicle bomb; //remove the "bomb"
	_boom = "SatchelCharge_Remote_Ammo" createVehicle (missionNamespace getVariable "bombPlace"); // creates the explosion object
	waitUntil { !isNull _boom }; // wait until bomb is created
	[_boom, 1] remoteExec ["setDamage", 0]; //well... boom
	missionNamespace setVariable ["exploded", true, true]; // set exploded to true for everyone
["scripts\matchflow\TwonMatch.sqf"] remoteExec ["execVM", 2];
};