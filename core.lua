local E = unpack(ElvUI)
if not E.Retail then return end -- stagger only exists on Retail
if E.myclass ~= 'MONK' then return end -- only load for monks

local format = format
local UnitStagger = UnitStagger
local UnitHealthMax = UnitHealthMax

-- Stagger color thresholds (same as ElvUI/Blizzard defaults)
local YELLOW_TRANSITION = STAGGER_YELLOW_TRANSITION or 0.3
local RED_TRANSITION = STAGGER_RED_TRANSITION or 0.6

-- Register the stagger aura spellIDs so oUF's UNIT_AURA filter allows them
local ElvUF = E.oUF
if ElvUF and ElvUF.Tags and ElvUF.Tags.Spells then
	ElvUF.Tags.Spells[124275] = true -- Light Stagger
	ElvUF.Tags.Spells[124274] = true -- Moderate Stagger
	ElvUF.Tags.Spells[124273] = true -- Heavy Stagger
end

-- Use throttled updates (0.1s) instead of event-based
-- This avoids all classic/retail UNIT_AURA payload filtering issues
local THROTTLE = 0.1

local function GetStagger(unit)
	local stagger = UnitStagger(unit) or 0
	local maxHP = UnitHealthMax(unit) or 1
	return stagger, maxHP
end

local function GetStaggerColor(ratio)
	if ratio >= RED_TRANSITION then
		return '|cffff4444'
	elseif ratio >= YELLOW_TRANSITION then
		return '|cffffff00'
	else
		return '|cff44ff44'
	end
end

-- [stagger:percent] - Shows stagger as % of max HP (goes above 100%)
E:AddTag('stagger:percent', THROTTLE, function(unit)
	local stagger, maxHP = GetStagger(unit)
	if stagger > 0 then
		return format('%.0f%%', (stagger / maxHP) * 100)
	end
end)

-- [stagger:current] - Shows raw stagger value
E:AddTag('stagger:current', THROTTLE, function(unit)
	local stagger = GetStagger(unit)
	if stagger > 0 then
		return format('%d', stagger)
	end
end)

-- [stagger:current:shortvalue] - Shows abbreviated stagger value (e.g., 152K)
E:AddTag('stagger:current:shortvalue', THROTTLE, function(unit)
	local stagger = GetStagger(unit)
	if stagger > 0 then
		return E:ShortValue(stagger)
	end
end)

-- [stagger:current-percent] - Shows both current value and percent
E:AddTag('stagger:current-percent', THROTTLE, function(unit)
	local stagger, maxHP = GetStagger(unit)
	if stagger > 0 then
		return format('%s - %.0f%%', E:ShortValue(stagger), (stagger / maxHP) * 100)
	end
end)

-- [stagger:current-max] - Shows stagger / maxHP
E:AddTag('stagger:current-max', THROTTLE, function(unit)
	local stagger, maxHP = GetStagger(unit)
	if stagger > 0 then
		return format('%s / %s', E:ShortValue(stagger), E:ShortValue(maxHP))
	end
end)

-- [staggercolor] - Color code based on stagger severity
E:AddTag('staggercolor', THROTTLE, function(unit)
	local stagger, maxHP = GetStagger(unit)
	if stagger > 0 then
		return GetStaggerColor(stagger / maxHP)
	end
end)

-- [stagger:deficit] - Shows how much more stagger until max HP
E:AddTag('stagger:deficit', THROTTLE, function(unit)
	local stagger, maxHP = GetStagger(unit)
	if stagger > 0 then
		local deficit = maxHP - stagger
		if deficit > 0 then
			return format('-%s', E:ShortValue(deficit))
		else
			return format('+%s', E:ShortValue(-deficit))
		end
	end
end)

-- Register tag info so they show up in Available Tags
local info = E.TagInfo
if info then
	info['stagger:percent'] = { category = 'Stagger', description = 'Stagger as a percentage of max HP (can exceed 100%)' }
	info['stagger:current'] = { category = 'Stagger', description = 'Current stagger amount (raw number)' }
	info['stagger:current:shortvalue'] = { category = 'Stagger', description = 'Current stagger amount (abbreviated, e.g. 152K)' }
	info['stagger:current-percent'] = { category = 'Stagger', description = 'Current stagger and percentage (e.g. 152K - 32%)' }
	info['stagger:current-max'] = { category = 'Stagger', description = 'Stagger current / max HP' }
	info['staggercolor'] = { category = 'Colors', description = 'Color code based on stagger severity (green/yellow/red)' }
	info['stagger:deficit'] = { category = 'Stagger', description = 'Difference between stagger and max HP' }
end
