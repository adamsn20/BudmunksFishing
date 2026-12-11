local ADDON_NAME, ns = ...
local DISPLAY_NAME = "Budmunk's Fishing"

local DEFAULTS = {
    fishKey = "F",
    hudPos = nil,
    catchLog = {},
}

local isFishingMode = false
local savedSoftInteract = nil

local frame = CreateFrame("Frame", "BudmunksFishingFrame")

local castButton = CreateFrame("Button", "BudmunksFishingCastButton", UIParent, "SecureActionButtonTemplate")
castButton:SetAttribute("type", "spell")
castButton:SetAttribute("spell", "Fishing")
castButton:RegisterForClicks("AnyUp", "AnyDown")

local function GetFishKey()
    return (ns.db and ns.db.fishKey) or DEFAULTS.fishKey
end

local function BindCast()
    if InCombatLockdown() then return end
    ClearOverrideBindings(frame)
    SetOverrideBindingClick(frame, true, GetFishKey(), "BudmunksFishingCastButton")
end

local function BindInteract()
    if InCombatLockdown() then return end
    ClearOverrideBindings(frame)
    SetOverrideBinding(frame, true, GetFishKey(), "INTERACTTARGET")
end

local function ToggleFishingMode()
    if InCombatLockdown() then
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r Cannot toggle during combat.")
        return
    end

    isFishingMode = not isFishingMode

    if isFishingMode then
        savedSoftInteract = GetCVar("SoftTargetInteract")
        SetCVar("SoftTargetInteract", "3")
        ns.Gear:EquipFishingGear()
        BindCast()
        ns.HUD:Show()
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r ON. Press |cffffff00" .. GetFishKey() .. "|r to cast and reel in.")
    else
        ClearOverrideBindings(frame)
        if savedSoftInteract then
            SetCVar("SoftTargetInteract", savedSoftInteract)
            savedSoftInteract = nil
        end
        ns.Gear:EquipRegularGear()
        ns.HUD:Hide()
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r OFF. Keybind and gear restored.")
    end
end

frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("UNIT_SPELLCAST_CHANNEL_START")
frame:RegisterEvent("UNIT_SPELLCAST_CHANNEL_STOP")
frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")

frame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
        BudmunksFishingDB = BudmunksFishingDB or {}
        for k, v in pairs(DEFAULTS) do
            if BudmunksFishingDB[k] == nil then
                BudmunksFishingDB[k] = v
            end
        end
        ns.db = BudmunksFishingDB

        BudmunksFishingCharDB = BudmunksFishingCharDB or {}
        ns.charDb = BudmunksFishingCharDB

        ns.HUD:RestorePosition()
        return
    end

    if event == "PLAYER_REGEN_ENABLED" then
        ns.Gear:OnCombatEnd()
        return
    end

    if not isFishingMode then return end

    if event == "UNIT_SPELLCAST_CHANNEL_START" and arg1 == "player" then
        local spellName = UnitChannelInfo("player")
        if spellName == "Fishing" then
            BindInteract()
        end
    elseif event == "UNIT_SPELLCAST_CHANNEL_STOP" and arg1 == "player" then
        BindCast()
    elseif event == "PLAYER_REGEN_DISABLED" then
        isFishingMode = false
        ClearOverrideBindings(frame)
        if savedSoftInteract then
            SetCVar("SoftTargetInteract", savedSoftInteract)
            savedSoftInteract = nil
        end
        ns.Gear:EquipRegularGear()
        ns.HUD:Hide()
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r Disabled due to combat. Weapons restored.")
    end
end)

local function PrintHelp()
    print("|cff00ccff" .. DISPLAY_NAME .. " Commands:|r")
    print("  |cffffff00/fish|r - Toggle Fishing Mode (keybind, Soft Interact, gear swap, HUD)")
    print("  |cffffff00/fish hud|r - Toggle the Zone Fishing HUD independently")
    print("  |cffffff00/fish db|r - Open the searchable Fishing Library")
    print("  |cffffff00/fish key <KEY>|r - Set your fishing keybind (current: |cff00ff99" .. GetFishKey() .. "|r)")
    print("  |cffffff00/fish savegear|r - Save currently equipped fishing gear")
    print("  |cffffff00/fish cleargear|r - Clear saved fishing gear (disable auto-swap)")
    print("  |cffffff00/fish reset|r - Reset HUD position to default")
    print("  |cffffff00/fish zone|r - Print your current Zone and Subzone names")
    print("  |cffffff00/fish help|r - Show this command list")
    print("  |cffffff00/fish clearlog|r - Reset your recorded catch statistics")
    print("  |cffffff00/fish export|r - Open a copyable export of your logged catch rates")
end

-- Slash commands
SLASH_BUDMUNKSFISHING1 = "/fish"
SlashCmdList["BUDMUNKSFISHING"] = function(msg)
    local raw = (msg or ""):match("^%s*(.-)%s*$")
    local cmd, arg = raw:match("^(%S+)%s*(.-)$")
    cmd = (cmd or ""):lower()

    if cmd == "" then
        ToggleFishingMode()
    elseif cmd == "help" or cmd == "?" then
        PrintHelp()
    elseif cmd == "hud" then
        ns.HUD:Toggle()
    elseif cmd == "db" or cmd == "lib" then
        ns.Library:Toggle()
    elseif cmd == "savegear" then
        ns.Gear:SaveFishingOutfit()
    elseif cmd == "cleargear" then
        ns.Gear:ClearFishingOutfit()
    elseif cmd == "key" then
        if arg == "" then
            print("|cff00ccff" .. DISPLAY_NAME .. ":|r Current keybind is |cffffff00" .. GetFishKey() .. "|r. Usage: /fish key G")
            return
        end
        local newKey = arg:upper()
        ns.db.fishKey = newKey
        if isFishingMode and not InCombatLockdown() then
            BindCast()
        end
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r Fishing keybind set to |cffffff00" .. newKey .. "|r.")
    elseif cmd == "reset" then
        ns.HUD:ResetPosition()
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r HUD position reset.")
    elseif cmd == "zone" then
        print(string.format("|cff00ccff%s:|r Zone = \"%s\" | Subzone = \"%s\"",
            DISPLAY_NAME, GetRealZoneText() or "", GetSubZoneText() or ""))
    elseif cmd == "clearlog" then
        ns.Logger:ClearAll()
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r Catch log cleared.")
    elseif cmd == "export" then
        ns.Logger:ShowExport()
    else
        print("|cff00ccff" .. DISPLAY_NAME .. ":|r Unknown command '" .. cmd .. "'. Type |cffffff00/fish help|r for a list of commands.")
    end
end