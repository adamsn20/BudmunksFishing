local ADDON_NAME, ns = ...
local DISPLAY_NAME = "Budmunk's Fishing - Library"

ns.Library = {}

local entries = {}          -- Flattened list of all zones + subzones
local filteredEntries = {}  -- Currently visible entries after search/filter
local listButtons = {}      -- Reusable row buttons in the left scroll pane
local activeSkillFilter = nil
local selectedEntry = nil

-- 1. Flatten ns.Database (including subzones) into a sorted array
local function BuildEntries()
    wipe(entries)
    for zoneName, data in pairs(ns.Database) do
        table.insert(entries, {
            label = zoneName,
            zone = zoneName,
            data = data,
        })
        if data.subzones then
            for subName, subData in pairs(data.subzones) do
                table.insert(entries, {
                    label = zoneName .. " - " .. subName,
                    zone = zoneName,
                    subzone = subName,
                    data = subData,
                })
            end
        end
    end

    table.sort(entries, function(a, b)
        if a.data.minSkill ~= b.data.minSkill then
            return a.data.minSkill < b.data.minSkill
        end
        return a.label < b.label
    end)
end

-- Helper: Check if an entry matches the search query (zone, fish, or school)
local function MatchesSearch(entry, query)
    if query == "" then return true end
    if entry.label:lower():find(query, 1, true) then return true end

    local function SearchCatches(list)
        if not list then return false end
        for _, fish in ipairs(list) do
            if fish.name:lower():find(query, 1, true) then return true end
        end
        return false
    end

    if SearchCatches(entry.data.inland) then return true end
    if SearchCatches(entry.data.coastal) then return true end

    if entry.data.schools then
        for _, school in ipairs(entry.data.schools) do
            if school:lower():find(query, 1, true) then return true end
        end
    end

    return false
end

-- 2. Main draggable window
local win = CreateFrame("Frame", "BudmunksFishingLibrary", UIParent, "BackdropTemplate")
win:SetSize(560, 420)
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

-- Allow closing with Escape key
table.insert(UISpecialFrames, "BudmunksFishingLibrary")

local title = win:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 16, -14)
title:SetText("|cff00ccff" .. DISPLAY_NAME .. "|r")

local closeBtn = CreateFrame("Button", nil, win, "UIPanelCloseButton")
closeBtn:SetPoint("TOPRIGHT", -6, -6)

-- 3. Search Box + "Current Zone" button
local searchBox = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
searchBox:SetSize(240, 22)
searchBox:SetPoint("TOPLEFT", 20, -44)
searchBox:SetAutoFocus(false)

local searchPlaceholder = searchBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
searchPlaceholder:SetPoint("LEFT", 4, 0)
searchPlaceholder:SetText("Search zone, fish, or school...")

local hereBtn = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
hereBtn:SetSize(110, 22)
hereBtn:SetPoint("LEFT", searchBox, "RIGHT", 10, 0)
hereBtn:SetText("Current Zone")

-- 4. Skill-tier filter buttons
local skillTiers = {
    { label = "All", value = nil },
    { label = "1+", value = 1 },
    { label = "55+", value = 55 },
    { label = "130+", value = 130 },
    { label = "205+", value = 205 },
    { label = "330+", value = 330 },
}

local filterButtons = {}
local prevBtn = nil
for _, tier in ipairs(skillTiers) do
    local btn = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
    btn:SetSize(48, 20)
    if not prevBtn then
        btn:SetPoint("TOPLEFT", 16, -72)
    else
        btn:SetPoint("LEFT", prevBtn, "RIGHT", 4, 0)
    end
    btn:SetText(tier.label)
    btn.tierValue = tier.value
    table.insert(filterButtons, btn)
    prevBtn = btn
end

-- 5. Left Pane: Scrollable zone list
local listContainer = CreateFrame("Frame", nil, win, "BackdropTemplate")
listContainer:SetPoint("TOPLEFT", 16, -100)
listContainer:SetPoint("BOTTOMLEFT", 16, 16)
listContainer:SetWidth(220)
listContainer:SetBackdrop({
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true, tileSize = 16, edgeSize = 12,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
})
listContainer:SetBackdropColor(0, 0, 0, 0.5)

local scrollFrame = CreateFrame("ScrollFrame", "BudmunksFishingLibScroll", listContainer, "UIPanelScrollFrameTemplate")
scrollFrame:SetPoint("TOPLEFT", 6, -6)
scrollFrame:SetPoint("BOTTOMRIGHT", -26, 6)

local scrollChild = CreateFrame("Frame", nil, scrollFrame)
scrollChild:SetSize(185, 1)
scrollFrame:SetScrollChild(scrollChild)

-- 6. Right Pane: Detail view
local detailPane = CreateFrame("Frame", nil, win, "BackdropTemplate")
detailPane:SetPoint("TOPLEFT", listContainer, "TOPRIGHT", 10, 0)
detailPane:SetPoint("BOTTOMRIGHT", -16, 16)
detailPane:SetBackdrop({
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true, tileSize = 16, edgeSize = 12,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
})
detailPane:SetBackdropColor(0, 0, 0, 0.5)

local detailText = detailPane:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
detailText:SetPoint("TOPLEFT", 12, -12)
detailText:SetPoint("RIGHT", -12, 0)
detailText:SetJustifyH("LEFT")
detailText:SetJustifyV("TOP")
detailText:SetSpacing(4)

local function AppendCatches(lines, header, list)
    if not list or #list == 0 then return end
    table.insert(lines, "")
    table.insert(lines, header)
    for _, fish in ipairs(list) do
        local suffix = fish.note and (" |cffaaaaaa(" .. fish.note .. ")|r") or ""
        table.insert(lines, "  • " .. fish.name .. suffix)
    end
end

local function RenderDetails(entry)
    selectedEntry = entry
    if not entry then
        detailText:SetText("|cffaaaaaaSelect a zone on the left to view fishing details.|r")
        return
    end

    local d = entry.data
    local lines = {
        "|cff00ccff" .. entry.label .. "|r",
        string.format("|cffffff00Skill:|r %d min  |  %d no-fail", d.minSkill, d.noFailSkill),
    }

    AppendCatches(lines, "|cff00ff99Inland (Freshwater):|r", d.inland)
    AppendCatches(lines, "|cff33ccffCoastal (Saltwater):|r", d.coastal)

    table.insert(lines, "")
    table.insert(lines, "|cffffcc00Fish Schools:|r")
    if not d.schools or #d.schools == 0 then
        table.insert(lines, "  • |cffaaaaaaNone|r")
    else
        for _, school in ipairs(d.schools) do
            table.insert(lines, "  • " .. school)
        end
    end

    detailText:SetText(table.concat(lines, "\n"))
end

-- 7. Refresh left list based on search + skill filter
local function RefreshList()
    local query = (searchBox:GetText() or ""):lower():match("^%s*(.-)%s*$")
    searchPlaceholder:SetShown(query == "")

    wipe(filteredEntries)
    for _, entry in ipairs(entries) do
        local skillMatch = (not activeSkillFilter) or (entry.data.minSkill == activeSkillFilter)
        if skillMatch and MatchesSearch(entry, query) then
            table.insert(filteredEntries, entry)
        end
    end

    -- Hide all existing buttons first
    for _, btn in ipairs(listButtons) do
        btn:Hide()
    end

    local rowHeight = 20
    for i, entry in ipairs(filteredEntries) do
        local btn = listButtons[i]
        if not btn then
            btn = CreateFrame("Button", nil, scrollChild)
            btn:SetSize(185, rowHeight)
            btn:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")

            btn.text = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            btn.text:SetPoint("LEFT", 4, 0)
            btn.text:SetPoint("RIGHT", -4, 0)
            btn.text:SetJustifyH("LEFT")
            btn.text:SetWordWrap(false)

            listButtons[i] = btn
        end

        btn:SetPoint("TOPLEFT", 0, -((i - 1) * rowHeight))
        btn.text:SetText(string.format("|cffaaaaaa[%d]|r %s", entry.data.minSkill, entry.label))
        btn:SetScript("OnClick", function()
            RenderDetails(entry)
        end)
        btn:Show()
    end

    scrollChild:SetHeight(math.max(1, #filteredEntries * rowHeight))

    if #filteredEntries > 0 then
        RenderDetails(filteredEntries[1])
    else
        RenderDetails(nil)
    end
end

-- Wire up controls
searchBox:SetScript("OnTextChanged", RefreshList)
searchBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)

for _, btn in ipairs(filterButtons) do
    btn:SetScript("OnClick", function(self)
        activeSkillFilter = self.tierValue
        RefreshList()
    end)
end

hereBtn:SetScript("OnClick", function()
    local zone = GetRealZoneText() or ""
    activeSkillFilter = nil
    searchBox:SetText(zone)
    RefreshList()
end)

-- Public API
function ns.Library:Toggle()
    if win:IsShown() then
        win:Hide()
    else
        if #entries == 0 then BuildEntries() end
        RefreshList()
        win:Show()
    end
end