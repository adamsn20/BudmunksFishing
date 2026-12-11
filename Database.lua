local ADDON_NAME, ns = ...

-- Reusable catch tables by skill tier & water type
-- (Exact drop rates are tracked live per zone by Logger.lua)
local CATCHES = {
    INLAND_STARTER = {
        { name = "Raw Brilliant Smallfish" },
        { name = "Raw Longjaw Mud Snapper" },
    },
    COASTAL_STARTER = {
        { name = "Raw Slitherskin Mackerel" },
        { name = "Raw Brilliant Smallfish" },
        { name = "Raw Longjaw Mud Snapper" },
    },
    INLAND_55 = {
        { name = "Raw Longjaw Mud Snapper" },
        { name = "Raw Bristle Whisker Catfish" },
        { name = "Raw Mithril Head Trout" },
    },
    COASTAL_55 = {
        { name = "Raw Rainbow Fin Albacore" },
        { name = "Raw Bristle Whisker Catfish" },
        { name = "Oily Blackmouth" },
        { name = "Raw Rockscale Cod" },
    },
    INLAND_130 = {
        { name = "Raw Bristle Whisker Catfish" },
        { name = "Raw Mithril Head Trout" },
        { name = "Raw Rockscale Cod" },
    },
    COASTAL_130 = {
        { name = "Raw Spotted Yellowtail" },
        { name = "Firefin Snapper" },
        { name = "Oily Blackmouth" },
        { name = "Raw Glossy Mightfish" },
        { name = "Raw Summer Bass / Winter Squid", note = "Seasonal" },
    },
    INLAND_205 = {
        { name = "Raw Sunscale Salmon", note = "Day" },
        { name = "Raw Nightfin Snapper", note = "Night" },
        { name = "Raw Mithril Head Trout" },
        { name = "Raw Whitescale Salmon" },
    },
    COASTAL_205 = {
        { name = "Raw Spotted Yellowtail" },
        { name = "Raw Glossy Mightfish" },
        { name = "Stonescale Eel", note = "Higher at Night" },
        { name = "Firefin Snapper" },
        { name = "Raw Summer Bass / Winter Squid", note = "Seasonal" },
    },
    INLAND_330 = {
        { name = "Raw Nightfin Snapper", note = "Night" },
        { name = "Raw Sunscale Salmon", note = "Day" },
        { name = "Raw Whitescale Salmon" },
        { name = "Raw Glossy Mightfish" },
    },
    COASTAL_330 = {
        { name = "Stonescale Eel", note = "Higher at Night" },
        { name = "Raw Glossy Mightfish" },
        { name = "Darkclaw Lobster" },
        { name = "Large Raw Mightfish" },
        { name = "Raw Summer Bass / Winter Squid", note = "Seasonal" },
    },
}

ns.Database = {
    ---------------------------------------------------------
    -- WOW: FOREVER CUSTOM ZONES
    ---------------------------------------------------------
    ["Zephras Isle"] = {
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_STARTER,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
        note = "Trainers in Valanaar & Shen'dar Village.",
    },
    ["Riverglades"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        coastal = CATCHES.COASTAL_205,
        schools = { "Stonescale Eel Swarm", "Firefin Snapper School", "Floating Wreckage" },
        note = "Trainer Krix in Powderfuse Port. Coastal pools drop Mithril Bound Trunks.",
    },

    ---------------------------------------------------------
    -- CAPITAL CITIES (No-Fail: 75)
    ---------------------------------------------------------
    ["Stormwind City"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Ironforge"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Darnassus"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Orgrimmar"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Thunder Bluff"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Undercity"] = {
        minSkill = 1, noFailSkill = 75,
        inland = {
            { name = "Raw Brilliant Smallfish" },
            { name = "Raw Longjaw Mud Snapper" },
            { name = "Sickly Looking Fish" },
        },
        schools = {},
    },

    ---------------------------------------------------------
    -- KALIMDOR
    ---------------------------------------------------------
    ["Teldrassil"] = {
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_STARTER,
        schools = {},
    },
    ["Durotar"] = {
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_STARTER,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
    },
    ["Mulgore"] = {
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Darkshore"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
    },
    ["The Barrens"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Firefin Snapper School", "Floating Wreckage" },
        subzones = {
            ["Lushwater Oasis"] = {
                minSkill = 1, noFailSkill = 75,
                inland = {
                    { name = "Deviate Fish" },
                    { name = "Raw Brilliant Smallfish" },
                    { name = "Raw Longjaw Mud Snapper" },
                },
                schools = { "School of Deviate Fish" },
            },
            ["The Forgotten Pools"] = {
                minSkill = 1, noFailSkill = 75,
                inland = {
                    { name = "Deviate Fish" },
                    { name = "Raw Brilliant Smallfish" },
                    { name = "Raw Longjaw Mud Snapper" },
                },
                schools = { "School of Deviate Fish" },
            },
            ["The Stagnant Oasis"] = {
                minSkill = 1, noFailSkill = 75,
                inland = {
                    { name = "Deviate Fish" },
                    { name = "Raw Brilliant Smallfish" },
                    { name = "Raw Longjaw Mud Snapper" },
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
            ["Hetaera's Clutch"] = {
                minSkill = 330, noFailSkill = 425,
                coastal = CATCHES.COASTAL_330,
                schools = { "Stonescale Eel Swarm", "Patch of Elemental Water" },
            },
            ["Scalebeard's Cave"] = {
                minSkill = 330, noFailSkill = 425,
                coastal = CATCHES.COASTAL_330,
                schools = {},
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
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Dun Morogh"] = {
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Tirisfal Glades"] = {
        minSkill = 1, noFailSkill = 25,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_STARTER,
        schools = {},
    },
    ["Westfall"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        coastal = CATCHES.COASTAL_55,
        schools = { "Oily Blackmouth School", "Floating Wreckage" },
    },
    ["Loch Modan"] = {
        minSkill = 1, noFailSkill = 75,
        inland = {
            { name = "Raw Loch Frenzy" },
            { name = "Raw Brilliant Smallfish" },
            { name = "Raw Longjaw Mud Snapper" },
        },
        schools = {},
    },
    ["Silverpine Forest"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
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
    ["Burning Steppes"] = {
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

    ---------------------------------------------------------
    -- FISHABLE DUNGEONS & RAIDS
    ---------------------------------------------------------
    ["The Deadmines"] = {
        minSkill = 1, noFailSkill = 75,
        inland = CATCHES.INLAND_STARTER,
        schools = {},
    },
    ["Wailing Caverns"] = {
        minSkill = 1, noFailSkill = 75,
        inland = {
            { name = "Deviate Fish" },
            { name = "Raw Brilliant Smallfish" },
            { name = "Raw Longjaw Mud Snapper" },
        },
        schools = {},
    },
    ["Blackfathom Deeps"] = {
        minSkill = 55, noFailSkill = 150,
        inland = CATCHES.INLAND_55,
        schools = {},
    },
    ["Scarlet Monastery"] = {
        minSkill = 130, noFailSkill = 225,
        inland = CATCHES.INLAND_130,
        schools = {},
    },
    ["Maraudon"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        schools = {},
    },
    ["The Temple of Atal'Hakkar"] = {
        minSkill = 205, noFailSkill = 300,
        inland = CATCHES.INLAND_205,
        schools = {},
    },
    ["Scholomance"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = {},
    },
    ["Stratholme"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = {},
    },
    ["Zul'Gurub"] = {
        minSkill = 330, noFailSkill = 425,
        inland = CATCHES.INLAND_330,
        schools = { "Muddy Churning Waters" },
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