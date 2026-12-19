local rm = require("__pf-functions__/recipe-manipulation")
local tm = require("__pf-functions__/technology-manipulation")
local misc = require("__pf-functions__/misc")

local function localised_technology_name(tech)
    local proto = data.raw.technology[tech]
    if proto.localised_name then
        return proto.localised_name
    end
    return { "?", {"technology-name." .. tech}, {"", {"technology-name." .. string.sub(tech, 1, #tech - 2)}, " ", string.sub(tech, -1)} }
end

data.raw["mod-data"]["adequate-alternatives-techs"].data["friction-reduction"] = {name="friction-reduction", weight=8, vulcanus=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["turbo-gears"] = {name="turbo-gears", weight=10, vulcanus=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["coated-steel-plate"] = {name="coated-steel-plate", weight=10, vulcanus=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["zinc-transport-belt"] = {name="zinc-transport-belt", weight=5, vulcanus=10}

data:extend({
    {
        type = "recipe",
        name = "friction-reduction",
        icons = {
            {
                icon = "__base__/graphics/icons/fluid/lubricant.png",
                icon_size = 64
            },
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/brass-balls.png"),
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        subgroup = "fluid-recipes",
        order = "c[oil-products]-a[lubricant]-b",
        categories = { "crafting-with-fluid" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 1,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "brass-balls", amount = 2 }
        },
        results = {
            {type="fluid", name="lubricant", amount=10}
        },
        allow_productivity=true
    },
    {
        type = "technology",
        name = "friction-reduction",
        icon = "__base__/graphics/technology/lubricant.png",
        icon_size = 256,
        prerequisites = {"lubricant"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="friction-reduction"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "turbo-gears",
        icons = {
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/iron-gear-wheel.png"),
                icon_size = 64
            },
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/bearing.png"),
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 1.5,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "bearing", amount = 1 },
            { type = "item", name = "galvanized-steel-plate", amount = 1 }
        },
        results = {
            {type="item", name="iron-gear-wheel", amount=5}
        },
        lasermill_dlc = { helium = -1, unlock = "turbo-gears" },
        allow_productivity=true
    },
    {
        type = "technology",
        name = "turbo-gears",
        icon = "__base__/graphics/technology/lubricant.png",
        icon_size = 256,
        prerequisites = {"lubricant"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="turbo-gears"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "coated-steel-plate",
        icons = {
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/galvanized-steel-plate.png"),
                icon_size = 64
            },
            {
                icon = "__base__/graphics/icons/plastic-bar.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting-with-fluid" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 3,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "steel-plate", amount = 3 },
            { type = "item", name = "plastic-bar", amount = 2 },
            { type = "fluid", name = "petroleum-gas", amount = 5 }
        },
        results = {
            {type="item", name="galvanized-steel-plate", amount=3}
        },
        lasermill_dlc = (misc.difficulty ~= 3) and { helium = -1, unlock = "coated-steel-plate" } or false,
        lasermill_vanilla = (misc.difficulty ~= 3) and { helium = -1, unlock = "coated-steel-plate" } or false,
        allow_productivity=(misc.difficulty ~= 3)
    },
    {
        type = "technology",
        name = "coated-steel-plate",
        icon = "__base__/graphics/technology/steel-processing.png",
        icon_size = 256,
        prerequisites = {"plastics"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="coated-steel-plate"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "zinc-transport-belt",
        icons = {
            {
                icon = "__base__/graphics/icons/transport-belt.png",
                icon_size = 64
            },
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/zinc-plate.png"),
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 0.75,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "iron-gear-wheel", amount = 1 },
            { type = "item", name = "zinc-plate", amount = 2 }
        },
        results = {
            {type="item", name="transport-belt", amount=3}
        }
    },
    {
        type = "recipe",
        name = "zinc-underground-belt",
        icons = {
            {
                icon = "__base__/graphics/icons/underground-belt.png",
                icon_size = 64
            },
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/zinc-plate.png"),
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 1,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "transport-belt", amount = 4 },
            { type = "item", name = "zinc-plate", amount = 9 }
        },
        results = {
            {type="item", name="underground-belt", amount=2}
        }
    },
    {
        type = "technology",
        name = "zinc-transport-belt",
        icon = "__base__/graphics/technology/logistics-1.png",
        icon_size = 256,
        prerequisites = {"logistics"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="zinc-transport-belt"},
            {type = "unlock-recipe", recipe="zinc-underground-belt"}
        },
        enabled = false
    }
})

if mods["ThemTharHillsMk2"] then
    data.raw["mod-data"]["adequate-alternatives-techs"].data["gilded-bearing"] = { name = "gilded-bearing", weight = 10, vulcanus = 5 }
    data.raw["mod-data"]["adequate-alternatives-techs"].data["buffoons-brass"] = { name = "buffoons-brass", weight = 10, vulcanus = 10 }

    data:extend({
        {
            type = "recipe",
            name = "gilded-bearing",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/bearing.png"),
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/gold-plate.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting-with-fluid" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 4,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "gold-plate",       amount = 2 },
                { type = "item", name = "brass-plate",       amount = 1 },
                { type = "fluid", name = "lubricant", amount = 10 }
            },
            results = {
                { type = "item", name = "bearing", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "gilded-bearing" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "gilded-bearing",
            icon = "__base__/graphics/technology/lubricant.png",
            icon_size = 256,
            prerequisites = { "lubricant" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "gilded-bearing" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "buffoons-brass",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/brass-precursor.png"),
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/gold-plate.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "gold-plate",       amount = 1 },
                { type = "item", name = "zinc-plate",       amount = 2 }
            },
            results = {
                { type = "item", name = "brass-precursor", amount = 4 }
            }
        },
        {
            type = "technology",
            name = "buffoons-brass",
            icon = "__ThemTharHillsMk2__/graphics/technology/gold-processing.png",
            icon_size = 256,
            prerequisites = { "gold-processing" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "buffoons-brass" }
            },
            enabled = false
        },
    })
end

if misc.difficulty > 1 then
    if mods["IfNickelMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["fake-battery"] = { name = "fake-battery", weight = 10, vulcanus = 5, fulgora = 10 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["magnetic-bearing"] = { name = "magnetic-bearing", weight = 10, fulgora = 10 }

        data:extend({
            {
                type = "recipe",
                name = "fake-battery",
                icons = {
                    {
                        icon = "__base__/graphics/icons/battery.png",
                        icon_size = 64
                    },
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/flywheel.png"),
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 3,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "flywheel",       amount = 1 },
                    { type = "item", name = "electric-motor", amount = 1 }
                },
                results = {
                    { type = "item", name = "battery", amount = 3 }
                },
                lasermill_dlc = { helium = -1, unlock = "fake-battery" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "fake-battery",
                icon = "__base__/graphics/technology/battery.png",
                icon_size = 256,
                prerequisites = { "battery" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "fake-battery" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "magnetic-bearing",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/bearing.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__IfNickelMk2__/graphics/icons/electromagnetic-coil.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 10,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "flywheel",       amount = 1 },
                    { type = "item", name = "electromagnetic-coil", amount = 4 }
                },
                results = {
                    { type = "item", name = "bearing", amount = 2 }
                },
                lasermill_dlc = { helium = -1, unlock = "magnetic-bearing" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "magnetic-bearing",
                icon = "__base__/graphics/technology/electronics.png",
                icon_size = 256,
                prerequisites = { "lubricant" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "magnetic-bearing" }
                },
                enabled = false
            },

        })
    end

    if mods["ThemTharHillsMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["triangulator"] = { name = "triangulator", weight = 10, fulgora = 10 }

        data:extend({
            {
                type = "recipe",
                name = "triangulator",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/gyro.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/transceiver.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 3,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "transceiver", amount = 10 },
                    { type = "item", name = "radar",       amount = 1 }
                },
                results = {
                    { type = "item", name = "gyro", amount = 10 }
                }
            },
            {
                type = "technology",
                name = "triangulator",
                icon = "__ThemTharHillsMk2__/graphics/technology/gold-electronics.png",
                icon_size = 256,
                prerequisites = { "electric-engine" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "triangulator" }
                },
                enabled = false
            }
        })

        if mods["quality"] then

            data.raw["mod-data"]["adequate-alternatives-techs"].data["homing-rocket"] = { name = "homing-rocket", weight = 5, combat = 10 }

            data:extend({
                {
                    type = "recipe",
                    name = "homing-rocket",
                    icons = {
                        {
                            icon = "__base__/graphics/icons/rocket.png",
                            icon_size = 64
                        },
                        {
                            icon = "__ThemTharHillsMk2__/graphics/icons/transceiver.png",
                            icon_size = 64,
                            scale = 0.25,
                            shift = { 8, -8 }
                        }
                    },
                    categories = { "crafting" },
                    enabled = false,
                    allow_as_intermediate = false,
                    allow_decomposition = false,
                    energy_required = 10,
                    auto_recycle = false,
                    ingredients = {
                        { type = "item", name = (misc.difficulty == 3) and "malleable-logarithmic-casing" or "iron-plate", amount = (misc.difficulty == 3) and 2 or 4 },
                        { type = "item", name = "explosives", amount = 2 },
                        { type = "item", name = "gyro",       amount = 1 },
                        { type = "item", name = "transceiver",       amount = 1 }
                    },
                    results = {
                        { type = "item", name = "rocket", amount = 2, quality_change = mods["tuner-upper"] and 2 or 1 }
                    }
                },
                {
                    type = "technology",
                    name = "homing-rocket",
                    icon = "__base__/graphics/technology/rocketry.png",
                    icon_size = 256,
                    prerequisites = { "rocketry" },
                    unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                    effects = {
                        { type = "unlock-recipe", recipe = "homing-rocket" }
                    },
                    enabled = false
                }
            })
        end
    end

    if mods["BrimStuffMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["express-belt-box"] = { name = "express-belt-box", weight = 5, vulcanus = 5, gleba = 5 }

        data:extend({
            {
                type = "recipe",
                name = "express-belt-box",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/express-gearbox.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__BrimStuffMk2__/graphics/icons/drive-belt.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "crafting-with-fluid" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 3,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "drive-belt",       amount = 5 },
                    { type = "item", name = "iron-stick", amount = 4 },
                    { type = "item", name = "galvanized-steel-plate", amount = 1 },
                    { type = "fluid", name = "lubricant", amount = 25 }
                },
                results = {
                    { type = "item", name = "express-gearbox", amount = 1 }
                },
                lasermill_dlc = { helium = -1, unlock = "express-belt-box" },
            },
            {
                type = "technology",
                name = "express-belt-box",
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/mechanical-engineering-2.png"),
                icon_size = 256,
                prerequisites = { "lubricant" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "express-belt-box" }
                },
                enabled = false
            }
        })
    end

    data.raw["mod-data"]["adequate-alternatives-techs"].data["three-ring-gyro"] = {name="three-ring-gyro", weight=5, fulgora=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["motorized-joint"] = {name="motorized-joint", weight=10, fulgora=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["stabilized-assembler"] = {name="stabilized-assembler", weight=5, vulcanus=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["rotary-linkages"] = {name="rotary-linkages", weight=5, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["armored-turret"] = {name="armored-turret", weight=5, early=5, vulcanus=5, combat=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["fake-gearbox"] = {name="fake-gearbox", weight=5, fulgora=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["high-density-structure"] = {name="high-density-structure", weight=5, vulcanus=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["advanced-inserter"] = {name="advanced-inserter", weight=10, early=5, gleba=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["vehicle-repurposing"] = {name="vehicle-repurposing", weight=10, early=5, gleba=5}

    data:extend({
        {
            type = "recipe",
            name = "three-ring-gyro",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/gyro.png"),
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/pipe-flange.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "flywheel", amount = 1 },
                { type = "item", name = "battery", amount = 1 },
                { type = "item", name = "pipe-flange", amount = 3 },
                { type = "item", name = "advanced-circuit", amount = 1 }
            },
            results = {
                {type="item", name="gyro", amount=1}
            },
            lasermill_dlc = { helium = -1, unlock = "three-ring-gyro" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "three-ring-gyro",
            icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/gyro.png"),
            icon_size = 256,
            prerequisites = {"electric-engine"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="three-ring-gyro"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "motorized-joint",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/complex-joint.png"),
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/fast-inserter.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "fast-inserter", amount = mods["IfNickel"] and 1 or 2 },
                { type = "item", name = "advanced-circuit", amount = 1 },
                { type = "item", name = "linkages", amount = misc.difficulty == 3 and (mods["IfNickel"] and 8 or 4) or (mods["IfNickel"] and 4 or 2) },
                { type = "item", name = "bearing", amount = 1 }
            },
            results = {
                {type="item", name="complex-joint", amount=1}
            },
            lasermill_dlc = { helium = -1, unlock = "motorized-joint" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "motorized-joint",
            icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/mechanical-engineering-2.png"),
            icon_size = 256,
            prerequisites = {"electric-engine"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="motorized-joint"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "stabilized-assembler",
            icons = {
                {
                    icon = "__base__/graphics/icons/assembling-machine-2.png",
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/gyro.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 0.5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "assembling-machine-1", amount = 1 },
                { type = "item", name = "gyro", amount = 1 },
                { type = "item", name = "electronic-circuit", amount = 1 }
            },
            results = {
                {type="item", name="assembling-machine-2", amount=1}
            },
        },
        {
            type = "technology",
            name = "stabilized-assembler",
            icon = "__base__/graphics/technology/automation-2.png",
            icon_size = 256,
            prerequisites = {"electric-engine"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="stabilized-assembler"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "rotary-linkages",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/linkages.png"),
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/iron-gear-wheel.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 2,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "iron-gear-wheel", amount = 1 },
                { type = "item", name = "plastic-bar", amount = 1 },
                { type = "item", name = "brass-plate", amount = 1 }
            },
            results = {
                {type="item", name="linkages", amount=3}
            },
            lasermill_dlc = { helium = -1, unlock = "rotary-linkages" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "rotary-linkages",
            icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/mechanical-engineering.png"),
            icon_size = 256,
            prerequisites = {"plastics"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="rotary-linkages"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "armored-turret",
            icons = {
                {
                    icon = "__base__/graphics/icons/gun-turret.png",
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/hardened-hull.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "iron-gear-wheel", amount = 10 },
                { type = "item", name = "hardened-hull", amount = 3 }
            },
            results = {
                {type="item", name="gun-turret", amount=1}
            },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "armored-turret",
            icon = "__base__/graphics/technology/gun-turret.png",
            icon_size = 256,
            prerequisites = {"steel-processing"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="armored-turret"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "fake-gearbox",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/fast-gearbox.png"),
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/electric-engine-unit.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = mods["IfNickelMk2"] and 2 or 1,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "electric-engine-unit", amount = 1 },
                { type = "item", name = "repair-pack", amount = mods["IfNickelMk2"] and 2 or 1 }
            },
            results = {
                {type="item", name="fast-gearbox", amount=mods["IfNickelMk2"] and 2 or 1}
            }
        },
        {
            type = "technology",
            name = "fake-gearbox",
            icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/mechanical-engineering.png"),
            icon_size = 256,
            prerequisites = {"steel-processing"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="fake-gearbox"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "high-density-structure",
            icons = {
                {
                    icon = "__base__/graphics/icons/low-density-structure.png",
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/hardened-hull.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 20,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "hardened-hull", amount = 5 },
                { type = "item", name = (misc.difficulty == 3) and "loadbearing-lattice" or "zinc-plate", amount = (misc.difficulty == 3) and 2 or 10 }
            },
            results = {
                {type="item", name="low-density-structure", amount=1}
            },
            allow_productivity = true,
            lasermill_vanilla = {helium=-1, unlock="high-density-structure"},
            lasermill_dlc = {helium=-1, unlock="high-density-structure"}
        },
        {
            type = "technology",
            name = "high-density-structure",
            icon = "__base__/graphics/technology/low-density-structure.png",
            icon_size = 256,
            prerequisites = {"low-density-structure"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="high-density-structure"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "advanced-inserter",
            icons = {
                {
                    icon = "__base__/graphics/icons/bulk-inserter.png",
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/complex-joint.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 0.5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "complex-joint", amount = 1 },
                { type = "item", name = "electric-engine-unit", amount = 1 },
                { type = "item", name = "processing-unit", amount = 1 }
            },
            results = {
                {type="item", name="bulk-inserter", amount=1}
            },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "advanced-inserter",
            icon = "__base__/graphics/technology/bulk-inserter.png",
            icon_size = 256,
            prerequisites = {"electric-engine"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="advanced-inserter"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "gearbox-express",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/express-gearbox.png"),
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/locomotive.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 0.5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "locomotive", amount = 1 },
                { type = "item", name = "bearing", amount = 20 },
                { type = "item", name = "repair-pack", amount = 5 }
            },
            results = {
                { type = "item", name = "express-gearbox", amount = 20 },
                { type = "item", name = "steel-plate", amount_min = 10, amount_max=15, ignored_by_productivity=15 },
            },
            main_product = "express-gearbox"
        },
        {
            type = "recipe",
            name = "gearbox-mobile",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/fast-gearbox.png"),
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/car.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 0.5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "car", amount = 1 },
                { type = "item", name = "bearing", amount = 5 },
                { type = "item", name = "repair-pack", amount = 5 }
            },
            results = {
                { type = "item", name = "fast-gearbox", amount = 10 },
                { type = "item", name = "steel-plate", amount_min = 2, amount_max=4, ignored_by_productivity=4 },
            },
            main_product = "fast-gearbox"
        },
        {
            type = "technology",
            name = "vehicle-repurposing",
            icon = "__base__/graphics/technology/automobilism.png",
            icon_size = 256,
            prerequisites = {"lubricant"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="gearbox-mobile"},
                {type = "unlock-recipe", recipe="gearbox-express"}
            },
            enabled = false
        }
    })
end

if misc.difficulty == 3 then
    data.raw["mod-data"]["adequate-alternatives-techs"].data["liquidbearing-lattice"] = {name="liquidbearing-lattice", weight=10, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["plastic-logarithmic-casing"] = {name="plastic-logarithmic-casing", weight=10, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["open-gearbox"] = {name="open-gearbox", weight=10, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["galvanized-pipe"] = {name="galvanized-pipe", weight=5, gleba=5, fulgora=8}

    data:extend({
        {
            type = "recipe",
            name = "coated-iron-plate",
            icons = {
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-panel.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/plastic-bar.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting-with-fluid" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "iron-plate", amount = 15 },
                { type = "item", name = "plastic-bar", amount = 2 },
                { type = "fluid", name = "petroleum-gas", amount = 5 }
            },
            results = {
                {type="item", name="galvanized-panel", amount=15}
            },
        },
        {
            type = "recipe",
            name = "coated-iron-stick",
            icons = {
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-rod.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/plastic-bar.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting-with-fluid" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "iron-stick", amount = 15 },
                { type = "item", name = "plastic-bar", amount = 2 },
                { type = "fluid", name = "petroleum-gas", amount = 5 }
            },
            results = {
                {type="item", name="galvanized-rod", amount=15}
            },
        },
        {
            type = "recipe",
            name = "coated-pipe",
            icons = {
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-tubing.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/plastic-bar.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting-with-fluid" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "pipe", amount = 15 },
                { type = "item", name = "plastic-bar", amount = 2 },
                { type = "fluid", name = "petroleum-gas", amount = 5 }
            },
            results = {
                {type="item", name="galvanized-tubing", amount=15}
            },
        },

        {
            type = "recipe",
            name = "liquidbearing-lattice",
            icons = {
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/loadbearing-lattice.png",
                    icon_size = 64
                },
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-tubing.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "galvanized-tubing", amount = 3 },
                { type = "item", name = "plastic-bar", amount = 1 }
            },
            results = {
                {type="item", name="loadbearing-lattice", amount=1}
            },
            lasermill_dlc = { helium = -1, unlock = "liquidbearing-lattice" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "liquidbearing-lattice",
            icon = "__base__/graphics/technology/steel-processing.png",
            icon_size = 256,
            prerequisites = {"plastics"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="liquidbearing-lattice"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "plastic-logarithmic-casing",
            icons = {
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/malleable-logarithmic-casing.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/plastic-bar.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "zinc-plate", amount = 1},
                { type = "item", name = "plastic-bar", amount = 3 }
            },
            results = {
                {type="item", name="malleable-logarithmic-casing", amount=1}
            },
            lasermill_dlc = { helium = -1, unlock = "plastic-logarithmic-casing" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "plastic-logarithmic-casing",
            icon = "__base__/graphics/technology/steel-processing.png",
            icon_size = 256,
            prerequisites = {"plastics"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="plastic-logarithmic-casing"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "open-gearbox",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/fast-gearbox.png"),
                    icon_size = 64
                },
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/loadbearing-lattice.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 12,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "loadbearing-lattice", amount = 1 },
                { type = "item", name = "electric-engine-unit", amount = 1 },
                { type = "item", name = "iron-gear-wheel", amount = 40 },
                { type = "item", name = "bearing", amount = 8 }
            },
            results = {
                {type="item", name="express-gearbox", amount=4}
            },
            lasermill_dlc = { helium = -1, unlock = "open-gearbox" },
        },
        {
            type = "technology",
            name = "open-gearbox",
            icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/mechanical-engineering.png"),
            icon_size = 256,
            prerequisites = {"lubricant"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="open-gearbox"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "galvanized-pipe",
            icons = {
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-tubing.png",
                    icon_size = 64
                },
                {
                    icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-panel.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "pipe-flange", amount = 1 },
                { type = "item", name = "galvanized-panel", amount = 5 }
            },
            results = {
                {type="item", name="galvanized-tubing", amount=5}
            },
            lasermill_dlc = { helium = -1, unlock = "galvanized-pipe" },
        },
        {
            type = "technology",
            name = "galvanized-pipe",
            icon = "__base__/graphics/technology/fluid-handling.png",
            icon_size = 256,
            prerequisites = {"electroplating"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="galvanized-pipe"}
            },
            enabled = false
        },
    })

    tm.AddUnlock("coated-steel-plate", "coated-iron-plate")
    tm.AddUnlock("coated-steel-plate", "coated-iron-stick")
    tm.AddUnlock("coated-steel-plate", "coated-pipe")
end

if mods["space-age"] then
    rm.AddRecipeCategory("zinc-transport-belt", "metallurgy")
    rm.AddRecipeCategory("zinc-underground-belt", "metallurgy")

    rm.AddRecipeCategory("triangulator", "electromagnetics")

    data.raw["mod-data"]["adequate-alternatives-techs"].data["sulfur-crystallization"] = { name = "sulfur-crystallization", weight = 2, vulcanus = 15 }
    data.raw["mod-data"]["adequate-alternatives-techs"].data["electrolytic-cell"] = { name = "electrolytic-cell", weight = 5, fulgora = 10 }
    data.raw["mod-data"]["adequate-alternatives-techs"].data["galvaniculture"] = { name = "galvaniculture", weight = 5, gleba = 10 }

    tm.AddUnlock("low-density-structure-productivity", {type="change-recipe-productivity", recipe="high-density-structure", change=0.1, hidden=true})
    tm.AddUnlock("high-density-structure", {type="nothing", icon="__AdequateAlternatives__/graphics/icons/productivity-up.png", icon_size = 64, effect_description = {"adequate-alternatives-still-gets-productivity", {"recipe-name.high-density-structure"}, localised_technology_name("low-density-structure-productivity")}})

    data:extend({
        {
            type = "recipe",
            name = "sulfur-crystallization",
            icons = {
                {
                    icon = "__base__/graphics/icons/sulfur.png",
                    icon_size = 64
                },
                {
                    icon = "__BrassTacksMk2__/graphics/icons/sphalerite.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "metallurgy" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 2,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "sphalerite",       amount = 3 }
            },
            results = {
                { type = "item", name = "sulfur", amount = 2 },
                { type = "item", name = "stone", amount = 1 }
            },
            main_product = "sulfur",
            allow_productivity = true
        },
        {
            type = "technology",
            name = "sulfur-crystallization",
            icon = "__base__/graphics/technology/sulfur-processing.png",
            icon_size = 256,
            prerequisites = { "foundry" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "sulfur-crystallization" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "zinc-biosmelting",
            icons = {
                {
                    icon = "__pf-sa-compat__/graphics/icons/molten-zinc.png",
                    icon_size = 64
                },
                {
                    icon = "__pf-sa-compat__/graphics/icons/zinc-bacteria.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            subgroup = "vulcanus-processes",
            order="a[melting]-d[zinc-ore-melting]-bio",
            categories = { "metallurgy" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 16,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "zinc-bacteria", amount = 10 },
                { type = "item", name = "carbon", amount = 1 },
            },
            results = {
                { type = "item", name = "spoilage", amount = 2 },
                { type = "fluid", name = "molten-zinc", amount = 100 }
            },
            allow_productivity = true
        },

        {
            type = "recipe",
            name = "graphite-zinc-casting",
            icons = {
                {
                    icon = "__pf-sa-compat__/graphics/icons/molten-zinc.png",
                    icon_size = 64
                },
                {
                    icon = "__space-age__/graphics/icons/carbon.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            subgroup = "vulcanus-processes",
            order = "b[casting]-baa",
            categories = { "metallurgy" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle=false,
            ingredients = {
                { type = "fluid", name = "molten-zinc", amount = 100 },
                { type = "item", name = "carbon", amount = 1 }
            },
            results = {
                {type="item", name="zinc-plate", amount=12}
            },
            allow_productivity = true
        },
        {
            type = "recipe",
            name = "graphite-brass-casting",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/brass-plate.png"),
                    icon_size = 64
                },
                {
                    icon = "__space-age__/graphics/icons/carbon.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            subgroup = "vulcanus-processes",
            order = "b[casting]-bba",
            categories = { "metallurgy" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle=false,
            ingredients = {
                { type = "fluid", name = "molten-zinc", amount = 30 },
                { type = "fluid", name = "molten-copper", amount = 30 },
                { type = "item", name = "carbon", amount = 1 }
            },
            results = {
                {type="item", name="brass-plate", amount=12}
            },
            allow_productivity = true
        },

        {
            type = "recipe",
            name = "electrolytic-cell",
            icons = {
                {
                    icon = "__base__/graphics/icons/battery.png",
                    icon_size = 64
                },
                {
                    icon = "__space-age__/graphics/icons/fluid/electrolyte.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "electromagnetics" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 2,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "zinc-plate",       amount = 1 },
                { type = "item", name = "copper-plate",       amount = 1 },
                { type = "fluid", name = "electrolyte",       amount = 2 },
            },
            results = {
                { type = "item", name = "battery", amount = 1 }
            },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "electrolytic-cell",
            icon = "__base__/graphics/technology/battery.png",
            icon_size = 256,
            prerequisites = { "holmium-processing" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "electrolytic-cell" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "steel-galvaniculture",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/galvanized-steel-plate.png"),
                    icon_size = 64
                },
                {
                    icon = "__pf-sa-compat__/graphics/icons/zinc-bacteria.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "organic" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 2,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "steel-plate",       amount = 1 },
                { type = "item", name = "zinc-bacteria",       amount = 1 },
            },
            results = {
                { type = "item", name = "galvanized-steel-plate", amount = 1, ignored_by_productivity= (misc.difficulty == 3) and 1 or 0},
                { type = "item", name = "zinc-bacteria", amount = 1, independent_probability=0.9, ignored_by_productivity = 1 }
            },
            main_product = "galvanized-steel-plate",
            allow_productivity = (misc.difficulty ~= 3)
        },
        {
            type = "technology",
            name = "galvaniculture",
            icon = "__space-age__/graphics/technology/bacteria-cultivation.png",
            icon_size = 256,
            prerequisites = { "bacteria-cultivation" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "steel-galvaniculture" }
            },
            enabled = false
        }
    })

    tm.AddUnlock("biosmelting", "zinc-biosmelting")
    tm.AddUnlock("graphite-molds", "graphite-zinc-casting")
    tm.AddUnlock("graphite-molds", "graphite-brass-casting")

    if misc.difficulty > 1 then

        data.raw["mod-data"]["adequate-alternatives-techs"].data["flexible-linkages"] = { name = "flexible-linkages", weight = 10, gleba = 5 }

        data:extend({
            {
                type = "recipe",
                name = "flexible-linkages",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/linkages.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__space-age__/graphics/icons/carbon-fiber.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 2,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "carbon-fiber",       amount = 1 },
                    { type = "item", name = "brass-plate",       amount = 2 },
                    { type = "item", name = "iron-stick",       amount = 2 },
                },
                results = {
                    { type = "item", name = "linkages", amount = 8}
                },
                lasermill_dlc = { helium = -1, unlock = "flexible-linkages" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "flexible-linkages",
                icon = "__space-age__/graphics/technology/carbon-fiber.png",
                icon_size = 256,
                prerequisites = { "carbon-fiber" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "flexible-linkages" }
                },
                enabled = false
            }
        })
    end

    if misc.difficulty == 3 then
        rm.AddProduct("electrolytic-cell", "depleted-zinc-salts", 3)

        data.raw["mod-data"]["adequate-alternatives-techs"].data["zinc-ion-conversion"] = { name = "zinc-ion-conversion", weight = 5, fulgora = 10 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["spurving-gelatinous-bearing"] = { name = "spurving-gelatinous-bearing", weight = 10, vulcanus=5, gleba=5 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["spurving-engine"] = { name = "spurving-engine", weight = 10, vulcanus=10 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["spurving-joint"] = { name = "spurving-joint", weight = 10, vulcanus=10 }

        data:extend({
            {
                type = "recipe",
                name = "panel-galvaniculture",
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-panel.png",
                        icon_size = 64
                    },
                    {
                        icon = "__pf-sa-compat__/graphics/icons/zinc-bacteria.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "organic" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 2,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "iron-plate",       amount = 5 },
                    { type = "item", name = "zinc-bacteria",       amount = 1 },
                },
                results = {
                    { type = "item", name = "galvanized-panel", amount = 5, ignored_by_productivity=5},
                    { type = "item", name = "zinc-bacteria", amount = 1, independent_probability=0.9, ignored_by_productivity = 1 }
                },
                main_product = "galvanized-panel",
            },
            {
                type = "recipe",
                name = "rod-galvaniculture",
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-rod.png",
                        icon_size = 64
                    },
                    {
                        icon = "__pf-sa-compat__/graphics/icons/zinc-bacteria.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "organic" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 2,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "iron-stick",       amount = 5 },
                    { type = "item", name = "zinc-bacteria",       amount = 1 },
                },
                results = {
                    { type = "item", name = "galvanized-rod", amount = 5, ignored_by_productivity=5},
                    { type = "item", name = "zinc-bacteria", amount = 1, independent_probability=0.9, ignored_by_productivity = 1 }
                },
                main_product = "galvanized-rod",
            },
            {
                type = "recipe",
                name = "tubing-galvaniculture",
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-tubing.png",
                        icon_size = 64
                    },
                    {
                        icon = "__pf-sa-compat__/graphics/icons/zinc-bacteria.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "organic" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 2,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "pipe",       amount = 5 },
                    { type = "item", name = "zinc-bacteria",       amount = 1 },
                },
                results = {
                    { type = "item", name = "galvanized-tubing", amount = 5, ignored_by_productivity=5},
                    { type = "item", name = "zinc-bacteria", amount = 1, independent_probability=0.9, ignored_by_productivity = 1 }
                },
                main_product = "galvanized-tubing",
            },

            {
                type = "recipe",
                name = "zinc-ion-conversion",
                icons = {
                    {
                        icon = "__space-age__/graphics/icons/holmium-plate.png",
                        icon_size = 64
                    },
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/depleted-zinc-salts.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "electromagnetics" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 5,
                auto_recycle = false,
                ingredients = {
                    { type = "fluid", name = "depleted-zinc-salts",       amount = 300 },
                    { type = "fluid", name = "holmium-solution",       amount = 100 },
                },
                results = {
                    { type = "item", name = "holmium-plate", amount = 5 },
                    { type = "fluid", name = "electrolyte", amount = 25 }
                },
                main_product = "holmium-plate",
                allow_productivity = true
            },
            {
                type = "technology",
                name = "zinc-ion-conversion",
                icon = "__space-age__/graphics/technology/holmium-processing.png",
                icon_size = 256,
                prerequisites = { "holmium-processing" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "zinc-ion-conversion" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "spurving-gelatinous-bearing",
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/spurving-bearing.png",
                        icon_size = 64
                    },
                    {
                        icon = "__space-age__/graphics/icons/jelly.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "metallurgy" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 10,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "tungsten-plate",       amount = 3 },
                    { type = "item", name = "jelly",       amount = 100 },
                    { type = "item", name = "bearing",       amount = 2 },
                    { type = "item", name = "pipe-flange",       amount = 2 },
                },
                results = {
                    { type = "item", name = "spurving-bearing", amount = 1 }
                },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "spurving-gelatinous-bearing",
                icon = "__space-age__/graphics/technology/tungsten-steel.png",
                icon_size = 256,
                prerequisites = { "tungsten-steel", "planet-discovery-gleba" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "spurving-gelatinous-bearing" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "spurving-engine",
                icons = {
                    {
                        icon = "__base__/graphics/icons/engine-unit.png",
                        icon_size = 64
                    },
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/spurving-bearing.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "metallurgy" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 100,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "spurving-bearing",       amount = 1 },
                    { type = "item", name = "fast-gearbox",       amount = 1 },
                    { type = "fluid", name = "molten-iron",       amount = 100 },
                    { type = "item", name = "galvanized-tubing",       amount = 20 }
                },
                results = {
                    { type = "item", name = "engine-unit", amount = 20 }
                },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "spurving-engine",
                icon = "__base__/graphics/technology/engine.png",
                icon_size = 256,
                prerequisites = { "tungsten-steel" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "spurving-engine" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "spurving-joint",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/complex-joint.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/spurving-bearing.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "metallurgy" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 20,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "tungsten-plate",       amount = 1 },
                    { type = "fluid", name = "lubricant",       amount = 100 },
                    { type = "item", name = "linkages",       amount = 60 },
                    { type = "item", name = "bearing",       amount = 10 }
                },
                results = {
                    { type = "item", name = "complex-joint", amount = 10 }
                },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "spurving-joint",
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "technology/mechanical-engineering-2.png"),
                icon_size = 256,
                prerequisites = { "tungsten-steel" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "spurving-joint" }
                },
                enabled = false
            }
        })

        tm.AddUnlock("galvaniculture", "panel-galvaniculture")
        tm.AddUnlock("galvaniculture", "rod-galvaniculture")
        tm.AddUnlock("galvaniculture", "tubing-galvaniculture")

    end
else
    data.raw["mod-data"]["adequate-alternatives-techs"].data["zinc-leaching"] = {name="zinc-leaching", weight=4, early=1}

    data:extend({
        {
            type = "recipe",
            name = "leached-zinc-plate",
            icons = {
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/zinc-plate.png"),
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/fluid/sulfuric-acid.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "chemistry" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 16,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "zinc-ore", amount = 8 },
                { type = "fluid", name = "sulfuric-acid", amount = 10 }
            },
            results = {
                {type="item", name="zinc-plate", amount=10}
            },
            crafting_machine_tint = {
                primary = {1, 1, 1},
                secondary = {1, 1, 0.5},
                tertiary = {0.4, 0.2, 0},
                quaternary = {1, 1, 0}
            },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "zinc-leaching",
            icon = "__base__/graphics/technology/sulfur-processing.png",
            icon_size = 256,
            prerequisites = {"sulfur-processing"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="leached-zinc-plate"}
            },
            enabled = false
        },
    })
end
