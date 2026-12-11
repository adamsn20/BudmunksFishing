local ADDON_NAME, ns = ...
local DISPLAY_NAME = "Budmunk's Fishing"

ns.HUD = {}

local hud = CreateFrame("Frame", "BudmunksFishingHUD", UIParent, "BackdropTemplate")
hud:SetSize(290, 220)
hud:SetPoint("CENTER", UIParent, "CENTER", 300, 0)
hud:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 },
})
hud:SetBackdropColor(0.05, 0.08, 0.12, 0.92)
hud:SetMovable(true)
hud:EnableMouse(true)
hud:RegisterForDrag("LeftButton")
hud:SetScript("OnDragStart", hud.StartMoving)
hud:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if ns.db then
        local point, _, relativePoint, x, y = self:GetPoint()
        ns.db.hudPos = {
            point = point,
            relativePoint = relativePoint,
            x = x,
            y = y,
        }
    end
end)
hud:Hide()

local title = hud:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 12, -10)
title:SetText("|cff00ccff" .. DISPLAY_NAME .. "|r")

local closeBtn = CreateFrame("Button", nil, hud, "UIPanelCloseButton")
closeBtn:SetPoint("TOPRIGHT", -2, -2)
closeBtn:SetScript("OnClick", function() hud:Hide() end)

local libBtn = CreateFrame("Button", nil, hud, "UIPanelButtonTemplate")
libBtn:SetSize(56, 20)
libBtn:SetPoint("RIGHT", closeBtn, "LEFT", 2, 0)
libBtn:SetText("Library")
libBtn:SetScript("OnClick", function()
    if ns.Library then
        ns.Library:Toggle()
    end
end)

local body = hud:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
body:SetPoint("TOPLEFT", 12, -34)
body:SetPoint("RIGHT", -12, 0)
body:SetJustifyH("LEFT")
body:SetJustifyV("TOP")
body:SetSpacing(3)

local function AppendCatchSection(lines, header, catchList)
    if not catchList or #catchList == 0 then return end
    table.insert(lines, "")
    table.insert(lines, header)
    for _, fish in ipairs(catchList) do
        local suffix = fish.note and (" |cffaaaaaa(" .. fish.note .. ")|r") or ""
        table.insert(lines, "  • " .. fish.name .. suffix)
    end
end

function ns.HUD:Update()
    local zone = GetRealZoneText() or "Unknown Zone"
    local subzone = GetSubZoneText() or ""
    local data, matchedName = ns.GetFishingData(zone, subzone)
    local locationKey = matchedName or zone

    local lines = {}
    table.insert(lines, "|cffffff00Location:|r " .. locationKey)

    if not data then
        table.insert(lines, "")
        table.insert(lines, "|cffaaaaaaNo baseline data for this zone yet.|r")
    else
        table.insert(lines, string.format(
            "|cffffff00Skill:|r %d min  |  %d no-fail",
            data.minSkill, data.noFailSkill
        ))

        if data.note then
            table.insert(lines, "|cffaaaaaa" .. data.note .. "|r")
        end

        AppendCatchSection(lines, "|cff00ff99Inland (Freshwater):|r", data.inland)
        AppendCatchSection(lines, "|cff33ccffCoastal (Saltwater):|r", data.coastal)

        table.insert(lines, "")
        table.insert(lines, "|cffffcc00Fish Schools:|r")
        if not data.schools or #data.schools == 0 then
            table.insert(lines, "  • |cffaaaaaaNone|r")
        else
            for _, school in ipairs(data.schools) do
                table.insert(lines, "  • " .. school)
            end
        end
    end

    -- Show live observed catch stats from Logger.lua
    if ns.Logger then
        local stats, casts = ns.Logger:GetStats(locationKey)
        if stats and casts > 0 then
            table.insert(lines, "")
            table.insert(lines, string.format("|cffff99ffYour Catches (%d casts):|r", casts))
            for i = 1, math.min(6, #stats) do
                local s = stats[i]
                table.insert(lines, string.format("  • %s |cffaaaaaa(%.0f%%, %d)|r", s.name, s.pct, s.count))
            end
        end
    end

    body:SetText(table.concat(lines, "\n"))

    local textHeight = body:GetStringHeight()
    hud:SetHeight(math.max(120, textHeight + 52))
end

function ns.HUD:Show()
    self:Update()
    hud:Show()
end

function ns.HUD:Hide()
    hud:Hide()
end

function ns.HUD:Toggle()
    if hud:IsShown() then
        self:Hide()
    else
        self:Show()
    end
end

function ns.HUD:RestorePosition()
    if ns.db and ns.db.hudPos then
        local p = ns.db.hudPos
        hud:ClearAllPoints()
        hud:SetPoint(p.point, UIParent, p.relativePoint, p.x, p.y)
    end
end

function ns.HUD:ResetPosition()
    if ns.db then
        ns.db.hudPos = nil
    end
    hud:ClearAllPoints()
    hud:SetPoint("CENTER", UIParent, "CENTER", 300, 0)
end

hud:RegisterEvent("ZONE_CHANGED")
hud:RegisterEvent("ZONE_CHANGED_INDOORS")
hud:RegisterEvent("ZONE_CHANGED_NEW_AREA")
hud:SetScript("OnEvent", function()
    if hud:IsShown() then
        ns.HUD:Update()
    end
end)