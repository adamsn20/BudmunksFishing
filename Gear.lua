local ADDON_NAME, ns = ...
local DISPLAY_NAME = "Budmunk's Fishing"

ns.Gear = {}

-- Slots tracked for fishing outfits:
-- 1 = Head, 8 = Feet, 10 = Hands, 16 = Main Hand, 17 = Off Hand
local FISHING_SLOTS = { 1, 8, 10, 16, 17 }
local WEAPON_SLOTS = { [16] = true, [17] = true }

local pendingArmorRestore = false

local EquipItem = (C_Item and C_Item.EquipItemByName) or EquipItemByName

-- Save currently equipped items in fishing slots as the character's Fishing Outfit
function ns.Gear:SaveFishingOutfit()
    if not ns.charDb then return end

    local outfit = {}
    local count = 0
    for _, slot in ipairs(FISHING_SLOTS) do
        local itemID = GetInventoryItemID("player", slot)
        if itemID then
            outfit[slot] = itemID
            count = count + 1
        end
    end

    if count == 0 then
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r No items found in fishing slots (Head, Hands, Feet, Weapon).")
        return
    end

    ns.charDb.fishingOutfit = outfit
    print(string.format("|cff00ccff%s:|r Saved %d item(s) to your Fishing Outfit.", DISPLAY_NAME, count))
end

function ns.Gear:ClearFishingOutfit()
    if not ns.charDb then return end
    ns.charDb.fishingOutfit = nil
    ns.charDb.regularOutfit = nil
    print("|cff00ccff" .. DISPLAY_NAME .. ":|r Fishing Outfit cleared (auto-swap disabled).")
end

-- Snapshot current regular gear and equip the saved Fishing Outfit
function ns.Gear:EquipFishingGear()
    if not ns.charDb or not ns.charDb.fishingOutfit then return end
    if InCombatLockdown() then return end

    -- Snapshot regular gear before swapping
    local regular = {}
    for _, slot in ipairs(FISHING_SLOTS) do
        local itemID = GetInventoryItemID("player", slot)
        if itemID then
            regular[slot] = itemID
        end
    end
    ns.charDb.regularOutfit = regular

    -- Equip fishing outfit
    for _, slot in ipairs(FISHING_SLOTS) do
        local fishItemID = ns.charDb.fishingOutfit[slot]
        if fishItemID and GetInventoryItemID("player", slot) ~= fishItemID then
            EquipItem(fishItemID, slot)
        end
    end
end

-- Restore regular gear (weapons swap immediately even in combat; armor waits if in combat)
function ns.Gear:EquipRegularGear()
    if not ns.charDb or not ns.charDb.regularOutfit then return end

    local inCombat = InCombatLockdown()

    for _, slot in ipairs(FISHING_SLOTS) do
        local regItemID = ns.charDb.regularOutfit[slot]
        if regItemID and GetInventoryItemID("player", slot) ~= regItemID then
            if not inCombat or WEAPON_SLOTS[slot] then
                EquipItem(regItemID, slot)
            else
                pendingArmorRestore = true
            end
        end
    end

    if not pendingArmorRestore then
        ns.charDb.regularOutfit = nil
    end
end

-- Called on PLAYER_REGEN_ENABLED to finish restoring armor after combat
function ns.Gear:OnCombatEnd()
    if pendingArmorRestore then
        pendingArmorRestore = false
        self:EquipRegularGear()
    end
end