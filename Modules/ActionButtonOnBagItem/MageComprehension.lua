local _, addon = ...

if not addon.IS_FOREVER then return; end

local _, _, classID = UnitClass("player");
if classID ~= 8 then return end;

local Processor = addon.LockpickHandler; ---@type PlumberLockpickHandler

local SPELL_ID = 1296017; -- Comprehend Scroll (the one in the Spell Book, instant)
local WATCH_SPELL_ID = {1309965, 1309973, 1310029, 1310030}; -- (5-s cast spells)
local SKILL_ID = 3012;
local SKILL_NAME;
local GetCVarBool = C_CVar.GetCVarBool;

local function IsSupportedScroll(fromBag, itemID, tooltipLines)
	if not (fromBag and tooltipLines) then return end; -- Unlike Pick lock. Comprehend Scroll cannot be cast in the trade window.

	local lineIndex = GetCVarBool("colorblindMode") and 4 or 3;    --Colorblind Mode: Quality becomes the 2nd line
	local line = tooltipLines[lineIndex];

	if line and line.type == 43 and line.usable and line.requirementType == 2 then
		--TooltipDataLineType.UsageRequirement = 43
		--TooltipDataUsageRequirementType.Skill = 2

		if not SKILL_NAME then
			local info = C_TradeSkillUI.GetProfessionInfoBySkillLineID(SKILL_ID);
			SKILL_NAME = info and info.professionName;
		end

		if SKILL_NAME then
			if string.find(line.leftText, SKILL_NAME, 1, true) then
				return true;
			end
		end
	end
end

local function EnableModule(state)
	if state then
		Processor:AddSupportedSpell(SPELL_ID, IsSupportedScroll, addon.L["Instruction Comprehend Scroll"], WATCH_SPELL_ID);
	else
		Processor:DisableAll();
	end
end

do
	local moduleData = {
		name = addon.L["ModuleName MageComprehension"],
		dbKey = "MageComprehension",
		description = addon.L["ModuleDescription MageComprehension"],
		toggleFunc = EnableModule,
		moduleAddedTime = 1798300000,
		categoryKeys = {
			"Inventory",
		},
	};

	addon.ControlCenter:AddModule(moduleData);
end
