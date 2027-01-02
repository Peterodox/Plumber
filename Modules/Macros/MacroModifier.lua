-- Drawer Macro: Allow modified clicks to execute different actions.
---- [Forever] Apply Poison to mainhand/offhand weapon with mod + left/right clicks.


local _, addon = ...
local L = addon.L;


---@class PlumberMacroModifier
local MacroModifier = {};
addon.MacroModifier = MacroModifier;


local format = string.format;
local IsModifierKeyDown = IsModifierKeyDown;
local GetWeaponEnchantInfo = C_Item.GetWeaponEnchantInfo;
local GetTemporaryEnchantmentInfo = C_PaperDollInfo.GetTemporaryEnchantmentInfo;
local FormatBuffDuration = addon.API.FormatBuffDuration;


---@class ModifiedActionInfo
---@field macroTextPattern string|table E.g. "/use %s 16". The macro conditional will replace %s.
---@field tooltip string|function? Show additional tooltip on the drawer button tooltip.
---@field targetMainHand boolean? True if the item is applied to main hand.
---@field targetOffHand boolean? True if the item is applied to off hand.
---@field rightTextGetter function? Set tooltip right text


---@class ModifiedItemInfo
---@field leftClick ModifiedActionInfo
---@field rightClick ModifiedActionInfo?
---@field keepFlyoutOpen boolean? If true, keep the SpellFlyout open after clicks (override SpellFlyout_CloseAfterClick).


---@type table<number, ModifiedItemInfo> -- [itemID] = ItemInfo
local Items = {}


local MouseTextures = {
	ALT_LEFT = "|TInterface/AddOns/Plumber/Art/Tooltip/MouseIcon:16:33:0:0:256:256:0:66:0:32|t",
	ALT_RIGHT = "|TInterface/AddOns/Plumber/Art/Tooltip/MouseIcon:16:33:0:0:256:256:0:66:32:64|t",
};


local function GetTempEnchantDurationText(slotID)
	if GetTemporaryEnchantmentInfo then
		local enchantInfo = GetTemporaryEnchantmentInfo(slotID);
		if enchantInfo and enchantInfo.hasExpirationTime then
			return FormatBuffDuration(enchantInfo.remainingTimeMs, true);
		end
	end
end

local function GetWeaponTextFromEnchantInfo(enchantInfo)
	--Debug
	--enchantInfo.enchantIconID = 132273;
	--enchantInfo.charges = 250;

	local text, durationText, chargeText;

	if enchantInfo.enchantIconID and enchantInfo.enchantIconID ~= 0 then
		text = format("|T%s:14:14:0:0:64:64:4:60:4:60|t", enchantInfo.enchantIconID); -- 14x14, Remove border.
	end
	if enchantInfo.timeLeft and enchantInfo.timeLeft >= 0 then
		durationText = FormatBuffDuration(enchantInfo.timeLeft, true)
		if text then
			text = text .. " " .. durationText;
		else
			text = durationText;
		end
	end
	if enchantInfo.charges and enchantInfo.charges > 0 then
		chargeText = "|cff808080x|r|cffcccccc"..enchantInfo.charges.."|r"; -- E.g. "x128" where "x" is darker.
		if text then
			text = text .. " " .. chargeText;
		else
			text = chargeText;
		end
	end
	return text;
end

---@param slotID 16|17|18 Main / Off / Ranged
---@param enchantType number Looking for a specific Enum.ItemEnchantType
---@return string? durationAndChargeText Format: Icon[optional] Duration / Charges[optional]
local function GetWeaponEnchantDurationText(slotID, enchantType)
	if GetWeaponEnchantInfo then
		local weaponSlot = (slotID == 16 and 0) or (slotID == 17 and 1) or (slotID == 18 and 2);
		if weaponSlot then
			local enchants = GetWeaponEnchantInfo(weaponSlot);
			if enchants then
				-- Usually 2
				-- 1st one is usually a temp, 2nd one seems to be rogue poison [Imbue].

				-- Default to Temp Enchants
				if not enchantType then enchantType = 2; end -- Enum.ItemEnchantType.Temporary

				for _, enchant in ipairs(enchants) do
					if enchant.hasEnchant and enchant.enchantType == enchantType then
						return GetWeaponTextFromEnchantInfo(enchant);
					end
				end
			end
		end
	end
end

---For Forever where Poisons have duration and charges (minus Crippling Poison).
local function GetWeaponPoisonDurationText(slotID)
	return GetWeaponEnchantDurationText(slotID, 3); -- Enum.ItemEnchantType.Imbue
end

---Add macro conditionals to the pattern.
---Note: Our icon says Alt+Click but we want any modified click to work.
---@param macroTextPattern string
---@param buttonIndex number? 1:Left, 2:Right
local function FormatMacroTextPattern_String(macroTextPattern, buttonIndex)
	if buttonIndex then
		return format(macroTextPattern, format("[mod,btn:%d]", buttonIndex));
	else
		return format(macroTextPattern, "[mod]");
	end
end

---@param macroTextPattern string|table
---@param buttonIndex number? 1:Left, 2:Right
local function FormatMacroTextPattern(macroTextPattern, buttonIndex)
	local macroText = "";
	if type(macroTextPattern) == "table" then
		for _, pattern in ipairs(macroTextPattern) do
			macroText = macroText .. "\n" .. FormatMacroTextPattern_String(pattern, buttonIndex);
		end
	else
		macroText = "\n" .. FormatMacroTextPattern_String(macroTextPattern, buttonIndex);
	end
	return macroText;
end

function MacroModifier:GetItemMacroText(itemID)
	if Items[itemID] then
		local info = Items[itemID];
		local macroText = format("/use [nomod] \"item:%d\"", itemID);
		if info.rightClick then
			macroText = macroText .. FormatMacroTextPattern(info.leftClick.macroTextPattern, 1);
			macroText = macroText .. FormatMacroTextPattern(info.rightClick.macroTextPattern, 2);
		else
			-- If no right-click variant, execute on both mouse clicks.
			macroText = macroText .. FormatMacroTextPattern(info.leftClick.macroTextPattern);
		end
		return macroText;
	else
		return format("/use \"item:%d\"", itemID);
	end
end

---@param tooltipFrame GameTooltip
---@param actionInfo ModifiedActionInfo
local function SetTooltip(tooltipFrame, actionInfo)
	if not actionInfo then return; end

	local r, g, b;
	if IsModifierKeyDown() then
		r, g, b = 0, 1, 0;
	else
		r, g, b = 0.1, 0.8, 0.1;
	end

	local leftText;
	if actionInfo.targetMainHand then
		leftText = MouseTextures.ALT_LEFT.." "..L["Apply To Main Hand"];
	elseif actionInfo.targetOffHand then
		leftText = MouseTextures.ALT_RIGHT.." "..L["Apply To Off Hand"];
	elseif actionInfo.tooltip then
		if type(actionInfo.tooltip) == "function" then
			leftText = actionInfo.tooltip();
		else
			leftText = actionInfo.tooltip;
		end
	end

	local rightText;
	if actionInfo.rightTextGetter then
		local slotID = (actionInfo.targetMainHand and 16) or (actionInfo.targetOffHand and 17);
		if slotID then
			rightText = actionInfo.rightTextGetter(slotID);
		end
	end

	if leftText then
		if rightText then
			tooltipFrame:AddDoubleLine(leftText, rightText, r, g, b, 1, 0.82, 0);
		else
			tooltipFrame:AddLine(leftText, r, g, b, false);
		end
	end
end

---@param tooltipFrame GameTooltip
---@param itemID number
function MacroModifier:SetSpecialItemTooltip(tooltipFrame, itemID)
	if not (itemID and Items[itemID]) then return; end
	local info = Items[itemID];
	tooltipFrame:AddLine(" ");
	SetTooltip(tooltipFrame, info.leftClick);
	SetTooltip(tooltipFrame, info.rightClick);
	tooltipFrame:Show();
end

function MacroModifier:ShouldKeepFlyoutOpenAfterClicks(itemID)
	return itemID and Items[itemID] and Items[itemID].keepFlyoutOpen;
end

---@param itemID number
---@param targetMainHand boolean?
---@param isImbue boolean?
---@return ModifiedActionInfo
local function CreateAction_UseItemOnWeaponSlot(itemID, targetMainHand, isImbue)
	local slotID = (not targetMainHand) and 17 or 16;
	return {
		macroTextPattern = {
			"/use %s \"item:"..itemID.."\"",
			"/use %s "..slotID,
		},
		targetMainHand = targetMainHand,
		targetOffHand = not targetMainHand,
		rightTextGetter = isImbue and GetWeaponPoisonDurationText or GetWeaponEnchantDurationText,
	};
end

---@param mainHandOnly boolean? True for Hunters (Retail), Ranged weapon is in main hand.
local function SetupWeaponEnhancementItem(itemID, isImbue, mainHandOnly)
	Items[itemID] = {
		leftClick = CreateAction_UseItemOnWeaponSlot(itemID, true, isImbue),
		rightClick = (not mainHandOnly and CreateAction_UseItemOnWeaponSlot(itemID, false, isImbue)) or nil,
		keepFlyoutOpen = true,
	};
end


if addon.IS_RETAIL then
	local StonesAndOils = {
		237367, 237369, -- Refulgent Weightstone
		237370, 237371, -- Refulgent Whetstone
		243733, 243734, -- Thalassian Phoenis Oil
		243735, 243736, -- Oil of Dawn
		243737, 243738, -- Smuggler's Enchanted Edge
	};

	-- Note: These items don't require you to select a slot,
	-- but we keep them because the tooltip can display buff durations.
	local HunterAmmos = {
		257749, 257750, -- Laced Zoomshots
		257751, 257752, -- Weighted Boomshots
	};

	for _, itemID in ipairs(StonesAndOils) do
		SetupWeaponEnhancementItem(itemID);
	end

	for _, itemID in ipairs(HunterAmmos) do
		SetupWeaponEnhancementItem(itemID, nil, true);
	end

elseif addon.IS_FOREVER then
	local RoguePoisons = {
		-- Instant
		6947, 6949, 6950, 8926, 8927, 8928, 21927,

		-- Crippling
		3775, 3776,

		-- Mind-numbing
		5237, 6951, 9186,

		-- Deadly
		2892, 2893, 8984, 8985, 20844, 22053, 22054,

		-- Wound
		10918, 10920, 10921, 10922,
	};

	local CommonWeapons = {
		-- Sharpening Stone
		2862, 2863, 2871, 7964, 12404, 23122, 18262,

		-- Weightstone
		3239, 3240, 3241, 7965, 12643,

		-- Oil
		3824, 20744, 20745, 20746, 20747, 20748, 20749, 20750,
	};

	local MageScrolls = { -- Apply to Staff only
		277494, 277495, 277496, 277497, 277498, 277500, 277501, 277502, 277503,
		274947, 275067, 277485, 277486, 277487, 277488, 277489,
	};

	for _, itemID in ipairs(RoguePoisons) do
		SetupWeaponEnhancementItem(itemID, true);
	end

	for _, itemID in ipairs(CommonWeapons) do
		SetupWeaponEnhancementItem(itemID);
	end

	for _, itemID in ipairs(MageScrolls) do
		SetupWeaponEnhancementItem(itemID, nil, true);
	end
end
