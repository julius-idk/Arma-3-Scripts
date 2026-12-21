if (!isNil "this") then { deleteVehicle this };


_defaultValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [1,1.5,2,2.5,3]],
	["transparicyOverTime_1", 0.20],
	["transparicyOverTime_2", 0.15],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.01],
	["dropInterval", 0.001],
	["burnTime", 5]
];

_smallTitanValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [1.5,2,2.5,3,3.5]],
	["transparicyOverTime_1", 0.20],
	["transparicyOverTime_2", 0.15],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.003],
	["dropInterval", 0.002],
	["burnTime", 5]
];

_bigTitanValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [1.5,2,2.5,3,3.5]],
	["transparicyOverTime_1", 0.20],
	["transparicyOverTime_2", 0.15],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.005],
	["dropInterval", 0.002],
	["burnTime", 10]
];

_defenderAndRehaValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [6,6.5,7,7.5,8]],
	["transparicyOverTime_1", 0.30],
	["transparicyOverTime_2", 0.20],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.01],
	["dropInterval", 0.002],
	["burnTime", 15]
];

_shipSAMsValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [3,3.5,4,4.5,5]],
	["transparicyOverTime_1", 0.30],
	["transparicyOverTime_2", 0.20],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.01],
	["dropInterval", 0.002],
	["burnTime", 15]
];

_shortRangeAAValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [1.5,2,2.5,3,3.5]],
	["transparicyOverTime_1", 0.20],
	["transparicyOverTime_2", 0.15],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.003],
	["dropInterval", 0.001],
	["burnTime", 3]
];

_longRangeAAValues = [
	["lifeTime", 30],
	["weight", 1.26],
	["sizeOverLifetime", [1.5,2,2.5,3,3.5]],
	["transparicyOverTime_1", 0.20],
	["transparicyOverTime_2", 0.15],
	["transparicyOverTime_3", 0.10],
	["transparicyOverTime_4", 0],
	["randomDirectionPeriod", 0.1],
	["randomDirectionIntensity", 0.003],
	["dropInterval", 0.001],
	["burnTime", 8]
];

MoreMSLSmoke_missileList = createHashMap;

MoreMSLSmoke_missileList set ["DefaultValues", _defaultValues];

MoreMSLSmoke_missileList set ["M_Titan_AA", _smallTitanValues];
MoreMSLSmoke_missileList set ["M_Titan_AA_static", _smallTitanValues];	

MoreMSLSmoke_missileList set ["M_Titan_AA_long", _bigTitanValues];

MoreMSLSmoke_missileList set ["ammo_Missile_mim145", _defenderAndRehaValues];
MoreMSLSmoke_missileList set ["ammo_Missile_s750", _defenderAndRehaValues];
	
MoreMSLSmoke_missileList set ["ammo_Missile_rim116", _shipSAMsValues];
MoreMSLSmoke_missileList set ["ammo_Missile_rim162", _shipSAMsValues];

MoreMSLSmoke_missileList set ["ammo_Missile_AA_R73", _shortRangeAAValues];
MoreMSLSmoke_missileList set ["ammo_Missile_BIM9X", _shortRangeAAValues];
MoreMSLSmoke_missileList set ["M_Air_AA", _shortRangeAAValues];
MoreMSLSmoke_missileList set ["Missile_AA_03_F", _shortRangeAAValues];
MoreMSLSmoke_missileList set ["Missile_AA_04_F", _shortRangeAAValues];

MoreMSLSmoke_missileList set ["ammo_Missile_AA_R77", _longRangeAAValues];
MoreMSLSmoke_missileList set ["ammo_Missile_AMRAAM_D", _longRangeAAValues];
MoreMSLSmoke_missileList set ["ammo_Missile_AMRAAM_C", _longRangeAAValues];
MoreMSLSmoke_missileList set ["M_Zephyr", _longRangeAAValues];

missionNamespace setVariable ["MoreMSLSmoke_missileList", MoreMSLSmoke_missileList, true];



_allDisplays = (allDisplays - [findDisplay 12,findDisplay 49,findDisplay 24,findDisplay 63]);
_correctDisplay = _allDisplays select ((count _allDisplays) -1);										
_display = _correctDisplay createDisplay "RscDisplayEmpty";	

_display setVariable ["tempDisableBtns_fnc", {
	params ["_display"];
	{ (_display displayCtrl _x) ctrlEnable false } forEach [1004, 1005];
	sleep 1.5;
	{ (_display displayCtrl _x) ctrlEnable true } forEach [1004, 1005];
}];

_background = _display ctrlCreate ["RscText", 1000];
_background ctrlSetPosition [0.3, 0.4, 0.4, 0.23];
_background ctrlSetBackgroundColor [0.1, 0.1, 0.1, 0.8];
_background ctrlCommit 0;

_title = _display ctrlCreate ["RscText", 1001];
_title ctrlSetPosition [0.3, 0.4, 0.4, 0.05];
_title ctrlSetText "More AA Missile Smoke";
_title ctrlSetBackgroundColor [0, 0, 0, 1];
_title ctrlSetFontHeight 0.049;
_title ctrlCommit 0;

_xBtn = _display ctrlCreate ["RscButton", 1002];
_xBtn ctrlSetPosition [0.65, 0.4, 0.05, 0.05];
_xBtn ctrlSetText "X";
_xBtn ctrlSetBackgroundColor [0.3, 0, 0, 1];
_xBtn ctrlCommit 0;
_xBtn ctrlAddEventHandler ["ButtonClick", "(ctrlParent (_this select 0)) closeDisplay 0"];

_text = _display ctrlCreate ["RscText", 1003];
_text ctrlSetPosition [0.38, 0.47, 0.4, 0.05];
_text ctrlSetText "Enable/Disable Script?";
_text ctrlSetFontHeight 0.046;
_text ctrlCommit 0;

_enableButton = _display ctrlCreate ["RscButton", 1004];
_enableButton ctrlSetPosition [0.31, 0.55, 0.15, 0.06];
_enableButton ctrlSetText "Enable";
_enableButton ctrlSetBackgroundColor [0, 0.5, 0, 1];
_enableButton ctrlCommit 0;
_enableButton ctrlAddEventHandler ["ButtonClick", {
	_display = ctrlParent (_this select 0);
	[] call MoreMSLSmoke_EnableScript;
	[_display] spawn (_display getVariable ["tempDisableBtns_fnc", {}]);
}];	

_disableButton = _display ctrlCreate ["RscButton", 1005];
_disableButton ctrlSetPosition [0.54, 0.55, 0.15, 0.06];
_disableButton ctrlSetText "Disable";
_disableButton ctrlSetBackgroundColor [0.5, 0, 0, 1];
_disableButton ctrlCommit 0;
_disableButton ctrlAddEventHandler ["ButtonClick", {
	_display = ctrlParent (_this select 0);
	[] call MoreMSLSmoke_DisableScript;
	[_display] spawn (_display getVariable ["tempDisableBtns_fnc", {}]);
}];


MoreMSLSmoke_EnableScript = {
	if (missionNamespace getVariable ["MoreMSLSmoke_Running", false]) exitWith {
		systemChat "[AA Missile Smoke] Script is already running";
	};	
	missionNamespace setVariable ["MoreMSLSmoke_Running", true, true];
	
	["[AA Missile Smoke] Script enabled. 'Map -> Random Script(s)' for more info."] remoteExec ["systemChat"];
	
	[[], {
		if (!hasInterface) exitWith {};
		waitUntil { sleep 0.1; !isNull (findDisplay 46) && { !isNil "MoreMSLSmoke_initOnPlayer_fnc" }};
		sleep 0.1;
		[] call MoreMSLSmoke_initOnPlayer_fnc;		
	}] remoteExec ["spawn", 0, "MoreMSLSmoke_initOnPlayer_JIPID"];
};


MoreMSLSmoke_DisableScript = {
	if !(missionNamespace getVariable ["MoreMSLSmoke_Running", false]) exitWith {
		systemChat "[AA Missile Smoke] Script isn't even running?";
	};
	missionNamespace setVariable ["MoreMSLSmoke_Running", false, true];
	
	["[AA Missile Smoke] Script disabled."] remoteExec ["systemChat"];
	
	remoteExec ["", "MoreMSLSmoke_initOnPlayer_JIPID"];

	[{
		if (!hasInterface) exitWith {};
		{
			_x removeEventhandler ["Fired", (_x getVariable ["MoreMSLSmoke_FiredEH", -100])];
		} forEach (allUnits + vehicles);		
		
		
		if (!isNil "MoreMSLSmoke_EntityCreatedMEH") then { 
			removeMissionEventHandler ["EntityCreated", MoreMSLSmoke_EntityCreatedMEH]; 
		};

		player removeDiaryRecord ["randomScriptsDiary_Subject", MoreMSLSmoke_DiaryRecord];
	}] remoteExec ["call"];
	

};


MoreMSLSmoke_initOnPlayer_fnc = {	
	_hasDiarySubject = player diarySubjectExists "randomScriptsDiary_Subject";
	if !(_hasDiarySubject) then {
		player createDiarySubject ["randomScriptsDiary_Subject", "Random Script(s)"];
	};	
	if (!isNil "MoreMSLSmoke_DiaryRecord") then {
		player removeDiaryRecord ["randomScriptsDiary_Subject", MoreMSLSmoke_DiaryRecord]; 
	};
	MoreMSLSmoke_DiaryRecord = player createDiaryRecord ["randomScriptsDiary_Subject", [
		"More AA Missile Smoke",
		"<br/>" +
		"<font size='17'>More AA Missile Smoke Script</font><br/><br/><br/>" +
		
		"Script which creates longer, more realistic smoke trails when an AA missile is fired.<br/><br/>" +
		"<font size='16'>Currently works for the following missiles:</font><br/>" +
		"- Titan AA (Handheld, Static, SPAA)<br/>" +
		"- S-750 Rhea Missiles<br/>" +
		"- MIM-145 Defender Missiles<br/>" +
		"- RIM 116 Spartan Missiles<br/>" +
		"- RIM 162 Centurion Missiles<br/>" +
		"- R73 Archer<br/>" +
		"- R77 Adder<br/>" +
		"- BIM 9X<br/>" +
		"- Falchion-22<br/>" +
		"- Sahr-3<br/>" +
		"- ASRAAM<br/>" +
		"- AMRAAM<br/>" +
		"- Zephyr<br/><br/>" +
		"<font color='#A50000'>! Not compatible with modded missiles !</font><br/><br/><br/>" +

		"- script by julius<br/>" +
		"(on workshop: More AA Missile Smoke)"	
	]];
	
	
	
	if (!isNil "MoreMSLSmoke_EntityCreatedMEH") then { removeMissionEventHandler ["EntityCreated", MoreMSLSmoke_EntityCreatedMEH] };
	MoreMSLSmoke_EntityCreatedMEH = addMissionEventhandler ["EntityCreated", {
		params ["_entity"];
		if !(_entity isKindOf "Man" || _entity isKindOf "LandVehicle" || _entity isKindOf "Air") exitWith {};
		[_entity] spawn {
			params ["_entity"];
			sleep 0.5;
			
			_entity removeEventhandler ["Fired", (_entity getVariable ["MoreMSLSmoke_FiredEH", -100])];
			_firedEH = _entity addEventHandler ["Fired", {
				if !((_this select 4) in MoreMSLSmoke_missileList) exitWith {};						
				_this spawn MoreMSLSmoke_createSmoke_fnc;	
			}];
			_entity setVariable ["MoreMSLSmoke_FiredEH", _firedEH];
		};
	}];


	{	
		_x removeEventhandler ["Fired", (_x getVariable ["MoreMSLSmoke_FiredEH", -100])];
		_firedEH = _x addEventHandler ["Fired", {		
			if !((_this select 4) in MoreMSLSmoke_missileList) exitWith {};						
			_this spawn MoreMSLSmoke_createSmoke_fnc;		
		}];
		_x setVariable ["MoreMSLSmoke_FiredEH", _firedEH];
	} forEach (allUnits + vehicles);
	
	
	MoreMSLSmoke_createSmoke_fnc = {
		_this params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile", "_gunner"];


		_missileParameters = createHashMapFromArray (MoreMSLSmoke_missileList getOrDefault [_ammo, (MoreMSLSmoke_missileList get "DefaultValues")]);
		
		_lifeTime = _missileParameters get "lifeTime";
		_weight = _missileParameters get "weight";
		_sizeOverLifetime = _missileParameters get "sizeOverLifetime";
		_transparicyOverTime_1 = _missileParameters get "transparicyOverTime_1";
		_transparicyOverTime_2 = _missileParameters get "transparicyOverTime_2";
		_transparicyOverTime_3 = _missileParameters get "transparicyOverTime_3";
		_transparicyOverTime_4 = _missileParameters get "transparicyOverTime_4";
		_randomDirectionPeriod = _missileParameters get "randomDirectionPeriod";
		_randomDirectionIntensity = _missileParameters get "randomDirectionIntensity";
		_dropInterval = _missileParameters get "dropInterval";
		_burnTime = _missileParameters get "burnTime";


		(wind apply { _x / 3 }) params ["_windX", "_windY"];

		_animationName = "";
		_particleType = "Billboard";
		_timerPriod = 1;
		_posRelativeToSource = [0,0,0];
		_moveVelocity = [_windX, _windY, (random [0.1, 0.2, 0.5])];
		_rotationVelocity = 20;
		_volume = 1;
		_rubbing = 0.005;
		_color = [		
				[0.6,0.6,0.6, _transparicyOverTime_1],
				[0.62,0.62,0.62, _transparicyOverTime_2],
				[0.64,0.64,0.64, _transparicyOverTime_3],
				[0.7,0.7,0.7, _transparicyOverTime_4]	
			];
		_animationSpeed = [1000];

		"Create Smoke";
		
		sleep 0.3;
		
		_particleSource = "#particlesource" createVehicle [0,0,0];
		_particleSource attachTo [_projectile,[0,-1,0]];

		_particleSource setParticleParams [
			["\A3\Data_F\ParticleEffects\Universal\Universal",16,12,8,0], 
			_animationName, 
			_particleType,
			_timerPriod, 
			_lifeTime, 
			_posRelativeToSource, 		
			_moveVelocity,
			_rotationVelocity, 
			_weight, 
			_volume, 
			_rubbing, 
			_sizeOverLifetime,
			_color,
			_animationSpeed, 
			_randomDirectionPeriod, 
			_randomDirectionIntensity, 
			"", 
			"", 
			_particleSource];
		
		_particleSource setDropInterval _dropInterval;
		
		_setTime = time + _burnTime;
		waitUntil { sleep 0.1; (time >= _setTime or isNull _projectile) };

		deleteVehicle _particleSource; 
		
	};	
};
missionNamespace setVariable ["MoreMSLSmoke_initOnPlayer_fnc", MoreMSLSmoke_initOnPlayer_fnc, true];
