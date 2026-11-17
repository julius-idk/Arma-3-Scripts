_mi8 = if (isNil "this" && { !isNull this }) then {
	if (typeOf this == "I_Heli_Transport_02_F") then {
		this
	} else {
		"I_Heli_Transport_02_F" createVehicle (getPosATL this);
	};		
} else {
	"I_Heli_Transport_02_F" createVehicle (getPosATL player);
};

_mi8 setObjectTextureGlobal [0, "a3\armor_f_tank\lt_01\data\lt_01_main_olive_co.paa"];
_mi8 setObjectTextureGlobal [1, "a3\armor_f_tank\lt_01\data\lt_01_main_olive_co.paa"];
_mi8 setObjectTextureGlobal [2, "a3\armor_f_tank\lt_01\data\lt_01_main_olive_co.paa"];

_mi8 addWeaponTurret ["Rocket_03_AP_Plane_CAS_02_F", [-1]];
_mi8 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_AP_F", [-1]];
_mi8 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_AP_F", [-1]];
_mi8 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_AP_F", [-1]];
_mi8 addWeaponTurret ["Rocket_03_HE_Plane_CAS_02_F", [-1]];
_mi8 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_HE_F", [-1]];
_mi8 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_HE_F", [-1]];
_mi8 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_HE_F", [-1]];

_mi8 addWeaponTurret ["Laserdesignator_pilotCamera", [0]];
_mi8 addMagazineTurret ["Laserbatteries", [0]];


_rocketPods = [];
{
	_s8Pod = createSimpleObject ["a3\weapons_f\dynamicloadout\pylonpod_rocket_01_f.p3d", [0,0,0]];    
	_s8Pod attachTo [_mi8, [_x, 2, -2.05]];   
	_rocketPods pushBack _s8Pod; 
} forEach [-3.4, -2.7, -2, 2, 2.7, 3.4];
"most left to most right";


_pylonMounts = [];
{
	_pylonMount = createSimpleObject ["Land_PortableCabinet_01_lid_olive_F", [0,0,0]];
	_pylonMount attachTo [_mi8, [_x, 2.5, -1.9]]; 
	_pylonMount setObjectTextureGlobal [0, "a3\armor_f_tank\lt_01\data\lt_01_main_olive_co.paa"];
	_pylonMounts pushBack _pylonMount;
} forEach [-2.6, 2.6];

_straps = [];
{
	_strap = createSimpleObject ["Land_WiredFence_01_pole_45_F", [0,0,0]]; 
	_strap attachTo [_mi8, [_x, 2.5, -1.3]]; 
	_straps pushBack _strap;
} forEach [-1.9, 1.9];


_pylonDrones = [];
{
	_Mi8_Pylon_AR2 = createVehicle ["B_UAV_01_F", [0,0,0], [], 0, "CAN_COLLIDE"];
	_Mi8_Pylon_AR2 attachTo [_mi8, [_x, 5, -2.35]]; 
	_pylonDrones pushBack _Mi8_Pylon_AR2;
	[_Mi8_Pylon_AR2, true] remoteExec ["hideObjectGlobal", 2];
	_Mi8_Pylon_AR2 setVariable ["Mi8Mohawk_hideFromZeus", true, true];
	
	_Mi8_Pylon_AR2 addWeaponTurret ["Rocket_03_AP_Plane_CAS_02_F", [-1]];
	_Mi8_Pylon_AR2 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_AP_F", [-1]];
	_Mi8_Pylon_AR2 addWeaponTurret ["Rocket_03_HE_Plane_CAS_02_F", [-1]];
	_Mi8_Pylon_AR2 addMagazineTurret ["PylonRack_20Rnd_Rocket_03_HE_F", [-1]];

	createVehicleCrew _Mi8_Pylon_AR2;
	deleteVehicle (gunner _Mi8_Pylon_AR2);
	_driver = driver _Mi8_Pylon_AR2;
	_driver disableAI "ALL";
	[_driver] joinSilent (createGroup civilian);

	_letter = if (_x == -2.7) then { "L" } else { "R" };
	_mi8 setVariable [("Mi8_Pylon_AR2_" + _letter), _Mi8_Pylon_AR2, true];
} forEach [-2.7, 2.7];


_aimpistol = createVehicle ["Item_optic_Aco", [0,0,0], [], 0, "CAN_COLLIDE"];    
_aimpistol attachTo [_mi8, [0.702, 6.82, -0.492]];
[_aimpistol, true] remoteExec ["hideObjectGlobal", 2];
_mi8 setVariable ["aimpistol", _aimpistol, true];
_aimpistol setVariable ["Mi8Mohawk_hideFromZeus", true, true];


[[_mi8, _rocketPods, _pylonMounts, _straps, _pylonDrones], {
	params ["_mi8", "_rocketPods", "_pylonMounts", "_straps", "_pylonDrones"]; 

	{
		_x setDir 180;
		_x setObjectScale 1.2;
	} forEach _rocketPods;
	
	{
		_x setObjectScale 3;
	} forEach _pylonMounts;
	
	{
		_x setDir (if (_forEachIndex == 0) then {180} else {0});
	} forEach _straps;		
	
	{
		_x setDir (getDir _mi8);
		_x allowDamage false;
		_x lock true;	
	} forEach _pylonDrones;
	
	(_mi8 getVariable ["aimpistol", objNull]) setDir 90;
	
	_mi8 addEventHandler ["Killed", {
		params ["_mi8"]; 
		if (!local _mi8) exitWith {};
		
		{ deleteVehicle _x } forEach (attachedObjects _mi8);
		remoteExec ["", ("Mi8Mohawk_JIPID_" + netId _mi8)];
	}];
	
	
	_mi8 addEventHandler ["Deleted", {
		params ["_mi8"];
		if (!local _mi8) exitWith {};
		
		{ deleteVehicle _x } forEach (attachedObjects _mi8);
		remoteExec ["", ("Mi8Mohawk_JIPID_" + netId _mi8)];
	}];	
	

	_mi8 addEventHandler ["Fired", {
		params ["_mi8", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_gunner"];
		if (!local _mi8) exitWith {};
		
		_mi8 setWeaponReloadingTime [driver _mi8, currentMuzzle (driver _mi8), 0.5]; 	
		deleteVehicle _projectile;
		
		_Mi8_Pylon_AR2_R = _mi8 getVariable ["Mi8_Pylon_AR2_R", objNull];
		_Mi8_Pylon_AR2_L = _mi8 getVariable ["Mi8_Pylon_AR2_L", objNull];

		if (_muzzle == "Rocket_03_AP_Plane_CAS_02_F") then {
			_Mi8_Pylon_AR2_R addEventHandler ["Fired", {
				_mi8 = (attachedTo (_this select 0));
				[(_this select 6), [_mi8, driver _mi8]] remoteExec ["setShotParents", 2];
				(_this select 0) removeEventHandler [_thisEvent, _thisEventHandler];
			}];	
			(driver _Mi8_Pylon_AR2_R) forceWeaponFire [_muzzle, "Burst"];
			_Mi8_Pylon_AR2_R setWeaponReloadingTime [(driver _Mi8_Pylon_AR2_R), _muzzle, 0.1]; 
			_Mi8_Pylon_AR2_R setVehicleAmmo 1;		
		};
		
		if (_muzzle == "Rocket_03_HE_Plane_CAS_02_F") then {
			_Mi8_Pylon_AR2_L addEventHandler ["Fired", { 
				_mi8 = (attachedTo (_this select 0));
				[(_this select 6), [_mi8, driver _mi8]] remoteExec ["setShotParents", 2];
				(_this select 0) removeEventHandler [_thisEvent, _thisEventHandler];
			}];			
			(driver _Mi8_Pylon_AR2_L) forceWeaponFire [_muzzle, "Burst"];
			_Mi8_Pylon_AR2_L setWeaponReloadingTime [(driver _Mi8_Pylon_AR2_L), _muzzle, 0.1]; 
			_Mi8_Pylon_AR2_L setVehicleAmmo 1;	
		};		
	}];
	
	
	"sync drone locality to heli locality";
	_mi8 addEventHandler ["Local", {
		params ["_mi8", "_isLocal"];
		_clientName = if (!isNull player) then { name player } else { "__SERVER__" };
		if (!_isLocal) exitWith { [format ["[Mi-8 Mohawk {DEBUG}] (%3) Locality OLD Owner %1 (%2)", clientOwner, _clientName, netID _mi8]] remoteExec ["diag_log"] };	
		"exec on new owner";
		_Mi8_Pylon_AR2_R = _mi8 getVariable ["Mi8_Pylon_AR2_R", objNull];
		_Mi8_Pylon_AR2_L = _mi8 getVariable ["Mi8_Pylon_AR2_L", objNull];		
		
		[[clientOwner, [_Mi8_Pylon_AR2_R, _Mi8_Pylon_AR2_L]], {
			params ["_clientID", "_drones"];
			{
				(driver _x) setOwner _clientID;
				_x setOwner _clientID;
			} forEach _drones;
		}] remoteExec ["call", 2];
		
		[format ["[Mi-8 Mohawk {DEBUG}] (%3) Locality NEW Owner %1 (%2)", clientOwner, _clientName, netID _mi8]] remoteExec ["diag_log"];				
	}];
	
	
	_mi8 addAction ["<t color='#0094FF'>Toggle Scope</t>", {
		params ["_mi8"];			   
		_aimpistol = _mi8 getVariable ["aimpistol", objNull];					
		[_aimpistol, !(isObjectHidden _aimpistol)] remoteExec ["hideObjectGlobal", 2];
	}, nil, 1.5, false, true, "", "(_this == driver _target)"];
	
}] remoteExec ["call", 0, ("Mi8Mohawk_JIPID_" + netId _mi8)];


[{
	if (!isNil "Mi8Mohawk_hideAR2sZeusLoop" && { !scriptDone Mi8Mohawk_hideAR2sZeusLoop }) then { terminate Mi8Mohawk_hideAR2sZeusLoop };
	Mi8Mohawk_hideAR2sZeusLoop = [] spawn {
		while { true } do {
			_allDummyDrones = (vehicles + (-1 allObjects 0)) select { _x getVariable ["Mi8Mohawk_hideFromZeus", false] };		
			{
				_curator = _x;
				_visibleDummyDrones = (_allDummyDrones select { _x in (curatorEditableObjects _curator) });			
				_curator removeCuratorEditableObjects [_visibleDummyDrones, true];	
			} forEach allCurators;
			sleep 1;
		};
	};
}] remoteExec ["call", 2];
