removeAllActions player;
if (side player == west) then {
	//First round 
	if (matchCount < 2) then {
		player addAction ["Класс: Еврей","scripts\loadouts\ctclasses\jew.sqf"];
		player addAction ["Класс: Агент 007","scripts\loadouts\ctclasses\bond.sqf"];
	};
	//2 to 3 round 
	if (matchCount < 4 && matchCount > 1) then {
		player addAction ["Класс: Лёгкая поддержка","scripts\loadouts\ctclasses\lsupport.sqf"];
		player addAction ["Класс: Бомж с дробовиком","scripts\loadouts\ctclasses\lhobo.sqf"];
	};
	//4 to 10 round with light armor 
	if (matchCount < 11 && matchCount > 3) then {
		player addAction ["Класс: Поддержка","scripts\loadouts\ctclasses\msupport.sqf"];
		player addAction ["Класс: Стрелок","scripts\loadouts\ctclasses\sturm.sqf"];
		player addAction ["Класс: Пулемётчик","scripts\loadouts\ctclasses\mmachine.sqf"];
		player addAction ["Класс: Снайпер","scripts\loadouts\ctclasses\sniper.sqf"];
	};
	//11 to last round with medium armor
	if (matchCount < 20 && matchCount > 10) then {
		player addAction ["Класс: Тяжёлый штурмовик","scripts\loadouts\ctclasses\grenadier.sqf"];
		player addAction ["Класс: Тяжёлый пулемётчик","scripts\loadouts\ctclasses\hmachine.sqf"];
		player addAction ["Класс: Крупнокалиберный снайпер","scripts\loadouts\ctclasses\hsniper.sqf"];
	};
};

if (side player == east) then {
	//First round 
	if (matchCount < 2) then {
		player addAction ["Класс: Еврей","scripts\loadouts\tclasses\jew.sqf"];
		player addAction ["Класс: Агент 007","scripts\loadouts\tclasses\bond.sqf"];
	};
	//2 to 3 round 
	if (matchCount < 4 && matchCount > 1) then {
		player addAction ["Класс: Лёгкая поддержка","scripts\loadouts\tclasses\lsupport.sqf"];
		player addAction ["Класс: Бомж с дробовиком","scripts\loadouts\tclasses\lhobo.sqf"];
	};
	//4 to 10 round with light armor 
	if (matchCount < 11 && matchCount > 3) then {
		player addAction ["Класс: Поддержка","scripts\loadouts\tclasses\msupport.sqf"];
		player addAction ["Класс: Стрелок","scripts\loadouts\tclasses\sturm.sqf"];
		player addAction ["Класс: Пулемётчик","scripts\loadouts\tclasses\mmachine.sqf"];
		player addAction ["Класс: Снайпер","scripts\loadouts\tclasses\sniper.sqf"];
	};
	//11 to last round with medium armor
	if (matchCount < 20 && matchCount > 10) then {
		player addAction ["Класс: Тяжёлый штурмовик","scripts\loadouts\tclasses\grenadier.sqf"];
		player addAction ["Класс: Тяжёлый пулемётчик","scripts\loadouts\tclasses\hmachine.sqf"];
		player addAction ["Класс: Крупнокалиберный снайпер","scripts\loadouts\tclasses\hsniper.sqf"];
	};
};
/*
actions get removed when player leaves "removeActions" trigger
*/
