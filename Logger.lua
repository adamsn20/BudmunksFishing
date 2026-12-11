local ADDON_NAME, ns = ...

ns.Logger = {}

local logFrame = CreateFrame("Frame")
logFrame:RegisterEvent("LOOT_OPENED")

local function GetLocationKey()
    local zone = GetRealZoneText() or "Unknown Zone"
    local subzone = GetSubZoneText() or ""
    local _, matchedName = ns.GetFishingData(zone, subzone)
    return matchedName or zone
end

logFrame:SetScript("OnEvent", function()
    if not ns.db then return end
    if IsFishingLoot and not IsFishingLoot() then return end

    ns.db.catchLog = ns.db.catchLog or {}
    local key = GetLocationKey()

    local entry = ns.db.catchLog[key]
    if not entry then
        entry = { casts = 0, items = {} }
        ns.db.catchLog[key] = entry
    end

    entry.casts = (entry.casts or 0) + 1

    local numItems = GetNumLootItems()
    for i = 1, numItems do
        local _, itemName, quantity = GetLootSlotInfo(i)
        if itemName and itemName ~= "" then
            local qty = (quantity and quantity > 0) and quantity or 1
            entry.items[itemName] = (entry.items[itemName] or 0) + qty
        end
    end

    -- Refresh HUD live if it's currently open
    if ns.HUD and ns.HUD.Update then
        ns.HUD:Update()
    end
end)

-- Returns sorted list of { name, count, pct } and total casts for a location key
function ns.Logger:GetStats(key)
    if not ns.db or not ns.db.catchLog or not ns.db.catchLog[key] then
        return nil, 0
    end

    local entry = ns.db.catchLog[key]
    local casts = entry.casts or 0
    if casts == 0 then return nil, 0 end

    local results = {}
    for itemName, count in pairs(entry.items) do
        local pct = (count / casts) * 100
        table.insert(results, { name = itemName, count = count, pct = pct })
    end

    table.sort(results, function(a, b)
        if a.count ~= b.count then
            return a.count > b.count
        end
        return a.name < b.name
    end)

    return results, casts
end

function ns.Logger:ClearAll()
    if ns.db then
        ns.db.catchLog = {}
    end
    if ns.HUD and ns.HUD.Update then
        ns.HUD:Update()
    end
end

-- Format all logged zones as ready-to-paste Database.lua snippets
function ns.Logger:FormatExport()
    if not ns.db or not ns.db.catchLog then
        return "-- No catches logged yet. Fish a few casts with /fish active first!"
    end

    local keys = {}
    for key, entry in pairs(ns.db.catchLog) do
        if entry.casts and entry.casts > 0 then
            table.insert(keys, key)
        end
    end

    if #keys == 0 then
        return "-- No catches logged yet. Fish a few casts with /fish active first!"
    end

    table.sort(keys)

    local lines = {
        "-- Budmunk's Fishing - Logged Catch Data",
        "-- Copy into Database.lua under the matching zone's inland or coastal table",
        "",
    }

    for _, key in ipairs(keys) do
        local stats, casts = self:GetStats(key)
        table.insert(lines, string.format('-- ["%s"] (%d casts)', key, casts))
        table.insert(lines, "{")
        for _, s in ipairs(stats) do
            local safeName = s.name:gsub('"', '\\"')
            table.insert(lines, string.format(
                '    { name = "%s", note = "%.1f%% (%d/%d)" },',
                safeName, s.pct, s.count, casts
            ))
        end
        table.insert(lines, "},")
        table.insert(lines, "")
    end

    return table.concat(lines, "\n")
end

-- Copyable Export Window
local exportWin = nil
local exportEditBox = nil

local function CreateExportWindow()
    local win = CreateFrame("Frame", "BudmunksFishingExport", UIParent, "BackdropTemplate")
    win:SetSize(480, 340)
    win:SetPoint("CENTER")
    win:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 8, right = 8, top = 8, bottom = 8 },
    })
    win:SetBackdropColor(0.05, 0.08, 0.12, 0.95)
    win:SetMovable(true)
    win:EnableMouse(true)
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", win.StartMoving)
    win:SetScript("OnDragStop", win.StopMovingOrSizing)
    win:SetClampedToScreen(true)
    win:Hide()

    table.insert(UISpecialFrames, "BudmunksFishingExport")

    local title = win:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -14)
    title:SetText("|cff00ccffExport Catch Log|r |cffaaaaaa(Ctrl+C to copy)|r")

    local closeBtn = CreateFrame("Button", nil, win, "UIPanelCloseButton")
    closeBtn:SetPoint("TOPRIGHT", -6, -6)

    local scrollFrame = CreateFrame("ScrollFrame", "BudmunksFishingExportScroll", win, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", 16, -42)
    scrollFrame:SetPoint("BOTTOMRIGHT", -36, 44)

    local editBox = CreateFrame("EditBox", nil, scrollFrame)
    editBox:SetMultiLine(true)
    editBox:SetFontObject(ChatFontNormal)
    editBox:SetWidth(420)
    editBox:SetAutoFocus(false)
    editBox:SetScript("OnEscapePressed", function() win:Hide() end)
    scrollFrame:SetScrollChild(editBox)

    local selectBtn = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
    selectBtn:SetSize(100, 22)
    selectBtn:SetPoint("BOTTOMLEFT", 16, 14)
    selectBtn:SetText("Select All")
    selectBtn:SetScript("OnClick", function()
        editBox:SetFocus()
        editBox:HighlightText()
    end)

    local doneBtn = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
    doneBtn:SetSize(80, 22)
    doneBtn:SetPoint("BOTTOMRIGHT", -16, 14)
    doneBtn:SetText("Close")
    doneBtn:SetScript("OnClick", function() win:Hide() end)

    exportWin = win
    exportEditBox = editBox
end

function ns.Logger:ShowExport()
    if not exportWin then
        CreateExportWindow()
    end

    exportEditBox:SetText(self:FormatExport())
    exportWin:Show()
    exportEditBox:SetFocus()
    exportEditBox:HighlightText()
end