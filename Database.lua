local ADDON_NAME, ns = ...

-- Reusable catch tables by skill tier & water type
local CATCHES = {
    INLAND_1 = {
        { name = "Raw Brilliant Smallfish", rate = "~55%" },
        { name = "Raw Longjaw Mud Snapper", rate = "~45%" },
    },
    COASTAL_1 = {
        { name = "Raw Slitherskin Mackerel", rate = "~45%" },
        { name = "Raw Brilliant Smallfish", rate = "~35%" },
        { name = "Raw Longjaw Mud Snapper", rate = "~20%" },
    },
    INLAND_55 = {
        { name = "Raw Longjaw Mud Snapper", rate = "~45%" },
        { name = "Raw Bristle Whisker Catfish", rate = "~40%" },
        { name = "Raw Mithril Head Trout", rate = "~15%" },
    },
    COASTAL_55 = {
        { name = "Raw Rainbow Fin Albacore", rate = "~35%" },
        { name = "Raw Bristle Whisker Catfish", rate = "~30%" },
        { name = "Oily Blackmouth", rate = "~20%" },
        { name = "Raw Rockscale Cod", rate = "~15%" },
    },
    INLAND_130 = {
        { name = "Raw Bristle Whisker Catfish", rate = "~45%" },
        { name = "Raw Mithril Head Trout", rate = "~40%" },
        { name = "Raw Rockscale Cod", rate = "~15%" },
    },
    COASTAL_130 = {
        { name = "Raw Spotted Yellowtail", rate = "~35%" },
        { name = "Firefin Snapper", rate = "~20%" },
        { name = "Oily Blackmouth", rate = "~15%" },
        { name = "Raw Summer Bass / Winter Squid", rate = "~15% (Seasonal)" },
        { name = "Raw Glossy Mightfish", rate = "~15%" },
    },
    INLAND_205 = {
        { name = "Raw Sunscale Salmon", rate = "~35% (Day)" },
        { name = "Raw Nightfin Snapper", rate = "~35% (Night)" },
        { name = "Raw Mithril Head Trout", rate = "~20%" },
        { name = "Raw Whitescale Salmon", rate = "~10%" },
    },
    COASTAL_205 = {
        { name = "Raw Spotted Yellowtail", rate = "~30%" },
        { name = "Raw Glossy Mightfish", rate = "~25%" },
        { name = "Stonescale Eel", rate = "~20% (Higher at Night)" },
        { name = "Raw Summer Bass / Winter Squid", rate = "~15% (Seasonal)" },
        { name = "Firefin Snapper", rate = "~10%" },
    },
    INLAND_330 = {
        { name = "Raw Nightfin Snapper", rate = "~35% (Night)" },
        { name = "Raw Sunscale Salmon", rate = "~30% (Day)" },
        { name = "Raw Whitescale Salmon", rate = "~25%" },
        { name = "Raw Glossy Mightfish", rate = "~10%" },
    },
    COASTAL_330 = {
        { name = "Stonescale Eel", rate = "~30% (Higher at Night)" },
        { name = "Raw Glossy Mightfish", rate = "~25%" },
        { name = "Darkclaw Lobster", rate = "~20%" },
        { name = "Large Raw Mightfish", rate = "~15%" },
        { name = "Raw Summer Bass / Winter Squid", rate = "~10% (Seasonal)" },
    },
}

ns.Database = {
    ---------------------------------------------------------
    -- CAPITAL CITIES
    ---------------------------------------------------------
    ["Stormwind City"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Ironforge"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Darnassus"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Orgrimmar"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Thunder Bluff"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Undercity"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },

    ---------------------------------------------------------
    -- KALIMDOR
    ---------------------------------------------------------
    ["Teldrassil"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_1,
        schools = {},
    },
    ["Durotar"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_1,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
    },
    ["Mulgore"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Darkshore"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
    },
    ["The Barrens"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Firefin Snapper School", "Floating Wreckage" },
        subzones = {
            ["Lushwater Oasis"] = {
                minSkill = 1, noFailSkill = 75,
                inland = {
                    { name = "Deviate Fish", rate = "~35%" },
                    { name = "Raw Brilliant Smallfish", rate = "~35%" },
                    { name = "Raw Longjaw Mud Snapper", rate = "~30%" },
                },
                schools = { "School of Deviate Fish" },
            },
            ["The Forgotten Pools"] = {
                minSkill = 1, noFailSkill = 75,
                inland = {
                    { name = "Deviate Fish", rate = "~35%" },
                    { name = "Raw Brilliant Smallfish", rate = "~35%" },
                    { name = "Raw Longjaw Mud Snapper", rate = "~30%" },
                },
                schools = { "School of Deviate Fish" },
            },
            ["The Stagnant Oasis"] = {
                minSkill = 1, noFailSkill = 75,
                inland = {
                    { name = "Deviate Fish", rate = "~35%" },
                    { name = "Raw Brilliant Smallfish", rate = "~35%" },
                    { name = "Raw Longjaw Mud Snapper", rate = "~30%" },
                },
                schools = { "School of Deviate Fish" },
            },
        },
    },
    ["Ashenvale"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Sagefish School", "Floating Wreckage" },
    },
    ["Stonetalon Mountains"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        schools = {},
    },
    ["Thousand Needles"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        schools = {},
    },
    ["Desolace"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        coastal = CATCHES.COASTAL_130,
        schools = { "Oily Blackmouth School", "Firefin Snapper School", "Floating Wreckage" },
    },
    ["Dustwallow Marsh"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        coastal = CATCHES.COASTAL_130,
        schools = { "Oily Blackmouth School", "Firefin Snapper School", "Floating Wreckage" },
    },
    ["Feralas"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        coastal = CATCHES.COASTAL_205,
        schools = { "Stonescale Eel Swarm", "Firefin Snapper School", "Greater Sagefish School", "Floating Wreckage" },
        subzones = {
            ["Jademir Lake"] = {
                minSkill = 330, noFailSkill = 425,
                inland = CATCHES.INLAND_330,
                schools = { "Greater Sagefish School" },
            },
        },
    },
    ["Tanaris"] = {
        minSkill = 205, noFailSkill = 300,
        coastal = CATCHES.COASTAL_205,
        schools = { "Stonescale Eel Swarm", "Firefin Snapper School", "Floating Wreckage" },
    },
    ["Azshara"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        coastal = CATCHES.COASTAL_205,
        schools = { "Stonescale Eel Swarm", "Firefin Snapper School", "Floating Wreckage", "Patch of Elemental Water" },
        subzones = {
            ["Bay of Storms"] = {
                minSkill = 330, noFailSkill = 425,
                coastal = CATCHES.COASTAL_330,
                schools = { "Stonescale Eel Swarm", "Patch of Elemental Water", "Floating Wreckage" },
            },
        },
    },
    ["Felwood"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        schools = {},
    },
    ["Un'Goro Crater"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        schools = {},
    },
    ["Moonglade"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        schools = {},
    },
    ["Winterspring"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = {},
    },
    ["Silithus"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = {},
    },

    ---------------------------------------------------------
    -- EASTERN KINGDOMS
    ---------------------------------------------------------
    ["Elwynn Forest"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Dun Morogh"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        schools = {},
    },
    ["Tirisfal Glades"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_1,
        schools = {},
    },
    ["Westfall"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
    },
    ["Loch Modan"] = {
        minSkill = 1, noFailSkill = 75,
        inland = {
            { name = "Raw Loch Frenzy", rate = "~45%" },
            { name = "Raw Brilliant Smallfish", rate = "~30%" },
            { name = "Raw Longjaw Mud Snapper", rate = "~25%" },
        },
        schools = {},
    },
    ["Silverpine Forest"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_1,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Sagefish School", "Floating Wreckage" },
    },
    ["Redridge Mountains"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        schools = { "Sagefish School" },
    },
    ["Duskwood"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        schools = {},
    },
    ["Wetlands"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Sagefish School", "Floating Wreckage" },
    },
    ["Hillsbrad Foothills"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Sagefish School", "Floating Wreckage" },
    },
    ["Alterac Mountains"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        schools = { "Greater Sagefish School" },
    },
    ["Arathi Highlands"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        coastal = CATCHES.COASTAL_130,
        schools = { "Oily Blackmouth School", "Firefin Snapper School", "Floating Wreckage" },
    },
    ["Stranglethorn Vale"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        coastal = CATCHES.COASTAL_130,
        schools = {
            "Oily Blackmouth School",
            "Firefin Snapper School",
            "Greater Sagefish School",
            "Bloodsail Wreckage",
            "School of Tastyfish (Sunday)",
        },
        subzones = {
            ["Jaguero Isle"] = {
                minSkill = 205, noFailSkill = 300,
                coastal = CATCHES.COASTAL_205,
                schools = { "Stonescale Eel Swarm", "Bloodsail Wreckage" },
            },
        },
    },
    ["Swamp of Sorrows"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        coastal = CATCHES.COASTAL_130,
        schools = { "Firefin Snapper School", "Floating Wreckage" },
    },
    ["The Hinterlands"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        coastal = CATCHES.COASTAL_205,
        schools = { "Stonescale Eel Swarm", "Firefin Snapper School", "Floating Wreckage" },
    },
    ["Western Plaguelands"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        schools = {},
    },
    ["Eastern Plaguelands"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = {},
    },
    ["Deadwind Pass"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = {},
    },
}

-- Lookup helper: checks for a specific subzone match first, then falls back to the main zone
function ns.GetFishingData(zone, subzone)
    local zoneData = ns.Database[zone]
    if not zoneData then
        return nil
    end

    if subzone and subzone ~= "" and zoneData.subzones and zoneData.subzones[subzone] then
        return zoneData.subzones[subzone], subzone
    end

    return zoneData, zone
end