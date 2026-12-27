-- Right-click a lockbox in your bag to unlock when you are not in combat
-- Game Issue #1: The game prioritizes the Soft Targeting target, so if the player is facing an object (e.g. mailbox, chair), the character will perform Pick Lock on that object
-- Game Issue #2: You'll get a "Invalid Target" error if the targeted lockbox is in the bank. (/use a bank item moves it into your bag)


local _, _, classID = UnitClass("player");
local _, _, raceID = UnitRace("player");
if classID ~= 4 and raceID ~= 37 then return end;

local _, addon = ...
local Processor = addon.LockpickHandler; ---@type PlumberLockpickHandler

local API = addon.API;
local IsWarningColor = API.IsWarningColor;
local Secret_CanAccess = API.Secret_CanAccess;
local find = string.find;
local GetCVarBool = C_CVar.GetCVarBool;

local TEXT_LOCKED = LOCKED or "Locked";
local SPELL_ID_PICK_LOCK = ((classID == 4) and 1804) or (312890);    --Rogue: Lock Pick  Mechagnome: Skeleton Pinkie

local function IsMouseoverItemLocked(fromBag, itemID, tooltipLines)
	if not tooltipLines then return end;

	local toIndex = GetCVarBool("colorblindMode") and 3 or 2;    --Colorblind Mode: Quality becomes the 2nd line

	local line, lineText;

	for i = 2, toIndex do
		line = tooltipLines[i];
		lineText = line and line.leftText;

		if not Secret_CanAccess(lineText) then
			return
		end

		if find(lineText, TEXT_LOCKED, 1, true) then      --Colorblind Mode: [++]Locked(Yellow), [-]Locked(Red)
			local r, g, b = line.leftColor:GetRGB();
			if IsWarningColor(r, g, b) then
				return false
			else
				return true
			end
		end
	end
end

local function EnableModule(state)
	if state then
		Processor:AddSupportedSpell(SPELL_ID_PICK_LOCK, IsMouseoverItemLocked, addon.L["Instruction Pick Lock"]);
	else
		Processor:DisableAll();
	end
end

do
	local moduleData = {
		name = addon.L["ModuleName HandyLockpick"],
		dbKey = "HandyLockpick",
		description = addon.L["ModuleDescription HandyLockpick"],
		toggleFunc = EnableModule,
		categoryID = 1,
		uiOrder = 100,
		categoryKeys = {
			"Inventory",
		},
	};

	addon.ControlCenter:AddModule(moduleData);
end
