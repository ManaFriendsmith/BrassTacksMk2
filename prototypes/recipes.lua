local rm = require("__pf-functions__/recipe-manipulation")
local misc = require("__pf-functions__/misc")

local gearbox_ingredients = {
    {type="item", name="iron-gear-wheel", amount=10},
    {type="item", name="galvanized-steel-plate", amount=1},
    {type="item", name="iron-stick", amount=8}
}
if misc.difficulty == 3 then
    gearbox_ingredients = {
        {type="item", name="iron-gear-wheel", amount=5},
        {type="item", name="malleable-logarithmic-casing", amount=1},
        {type="item", name="iron-stick", amount=4}
    }
end

data:extend({
    {
        type = "recipe",
        name = "zinc-plate",
        categories={"smelting"},
        ingredients = {
            {type="item", name="zinc-ore", amount=1}
        },
        results = {
            {type="item", name="zinc-plate", amount=1}
        },
        energy_required = 3.2,
        allow_productivity = true,
        auto_recycle = false,
        enabled = true
    },
    {
        type = "recipe",
        name = "brass-precursor",
        categories={"crafting"},
        ingredients = {
            {type="item", name="zinc-plate", amount=1},
            {type="item", name="copper-plate", amount=1}
        },
        results = {
            {type="item", name="brass-precursor", amount=2}
        },
        auto_recycle = false,
        energy_required = 0.5,
        enabled = true
    },
    {
        type = "recipe",
        name = "brass-plate",
        categories={"smelting"},
        ingredients = {
            {type="item", name="brass-precursor", amount=1}
        },
        results = {
            {type="item", name="brass-plate", amount=1}
        },
        energy_required = 1.6,
        allow_productivity = true,
        auto_recycle = false,
        enabled = true
    },
    {
        type = "recipe",
        name = "galvanized-steel-plate",
        categories = misc.difficulty == 3 and {"electroplating"} or {"advanced-crafting"},
        ingredients = misc.difficulty == 3 and {
            {type="item", name="steel-plate", amount=1},
            {type="item", name="zinc-plate", amount=1},
            {type="fluid", name="water", amount=25}
        } or {
            {type="item", name="steel-plate", amount=1},
            {type="item", name="zinc-plate", amount=1}
        },
        results = misc.difficulty == 3 and {
            {type="fluid", name="depleted-zinc-salts", amount=10},
            {type="item", name="galvanized-steel-plate", amount=1, ignored_by_productivity=mods["recycler"] and 1 or 0}
        } or {
            {type="item", name="galvanized-steel-plate", amount=1, ignored_by_productivity=mods["recycler"] and 1 or 0}
        },
        main_product = "galvanized-steel-plate",
        energy_required = misc.difficulty == 3 and 2 or 3,
        allow_productivity = true,
        auto_recycle = false,
        enabled = false
    },
    {
        type = "recipe",
        name = "brass-balls",
        categories={"advanced-crafting"},
        ingredients = {
            {type="item", name="brass-plate", amount=1}
        },
        results = {
            {type="item", name="brass-balls", amount=2}
        },
        energy_required = 0.5,
        lasermill_vanilla = {helium = -1},
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "bearing",
        categories={"crafting-with-fluid"},
        ingredients = {
            {type="item", name="brass-plate", amount=2},
            {type="item", name="brass-balls", amount=4},
            {type="fluid", name="lubricant", amount=5}
        },
        results = {
            {type="item", name="bearing", amount=1}
        },
        energy_required = 4,
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    },
})

if mods["LunarLandings"] then
    data:extend({
        {
            type = "recipe",
            name = "cheese-ore-processing",
            categories={"ll-electric-smelting"},
            subgroup = "ll-raw-material-moon",
            order = "a[moon-rock]-d",
            icon = "__BrassTacksMk2__/graphics/icons/cheese-ore.png",
            icon_size = 64,
            energy_required = 10,
            ingredients = {
                {type="item", name="cheese-ore", amount=20}
            },
            results = {
                {type="item", name="zinc-ore", amount=10},
                {type="item", name="ll-moon-rock", amount=3},
                {type="fluid", name="light-oil", amount=10, fluidbox_index = 1}
            },
            always_show_products = true,
            auto_recycle = false,
            enabled = false
        }
    })
end

if tune_up_data then
  if not mods["space-age"] then
    tune_up_data.recipes["zinc-ore"] = {
        categories={"purification"},
        count = 5,
        energy_required = 1,
        ingredients = {{{"zinc-ore", 5}, {"stone", 1}, {"sulfuric-acid", 25}}}
    }
  end

  tune_up_data.recipes["zinc-bacteria"] = {
    categories={"purification"},
    count = 4,
    energy_required = 2,
    result_is_always_fresh = true,
    ingredients = { { { "zinc-bacteria", 1 }, { "philosophers-hormone", 1 }, { "growth-serum", 5 } }, { { "zinc-bacteria", 1 }, { "nutrients", 8 } } }
  }

  tune_up_data.recipes["sphalerite"] = {
      categories={"purification"},
      count = 5,
      energy_required = 1,
      ingredients = {{{"sphalerite", 5}, {"sulfur", 1}, {"sulfuric-acid", 25}}}
  }

  tune_up_data.recipes["zinc-plate"] = {
    categories={"purification"},
    count = 10,
    energy_required = 10,
    ingredients = {{{"zinc-plate", 5}, {"sulfuric-acid", 50}, {"calcite", 1}}, {{"stone", 1}, {"zinc-ore", 10}}}
  }

  tune_up_data.recipes["brass-plate"] = {
    categories={"purification"},
    count = 10,
    energy_required = 10,
    ingredients = {{{"brass-plate", 5}, {"sulfuric-acid", 50}, {"calcite", 1}}, {{"stone", 1}, {"zinc-ore", 5}, {"copper-ore", 5}}}
  }

  tune_up_data.recipes["galvanized-steel-plate"] = {
    categories={"purification"},
    count = 1,
    energy_required = 4,
    ingredients = {{{"zinc-plate", 2}, {"lubricant", 5}, {"depleted-zinc-salts", 20, "force-byproduct"}}, {{"zinc-plate", 2}, {"lubricant", 5}}}
  }

  tune_up_data.recipes["galvanized-rod"] = {
    categories={"purification"},
    count = 10,
    energy_required = 4,
    ingredients = {{{"zinc-plate", 2}, {"lubricant", 5}, {"depleted-zinc-salts", 20, "force-byproduct"}}}
  }

  tune_up_data.recipes["galvanized-panel"] = {
    categories={"purification"},
    count = 5,
    energy_required = 4,
    ingredients = {{{"zinc-plate", 2}, {"lubricant", 5}, {"depleted-zinc-salts", 20, "force-byproduct"}}}
  }

  tune_up_data.recipes["galvanized-tubing"] = {
    categories={"purification"},
    count = 5,
    energy_required = 4,
    ingredients = {{{"zinc-plate", 2}, {"lubricant", 5}, {"depleted-zinc-salts", 20, "force-byproduct"}}}
  }

  tune_up_data.recipes["bearing"] = {
    categories={"tuning-up"},
    count = 3,
    energy_required = 6,
    ingredients = { { { "steel-plate", 1 }, { "brass-balls", 10 } } },
    scrap_types = { { "metal-scrap", 1 } },
    scrap_yield = 4
  }

  tune_up_data.recipes["brass-balls"] = {
    categories={"tuning-up"},
    count = 6,
    energy_required = 3,
    ingredients = { { { "brass-balls", 4 }, { "lubricant", 10 } } },
    scrap_types = { { "metal-scrap", 1 } },
    scrap_yield = 1
  }

  tune_up_data.recipes["pipe-flange"] = {
    categories={"tuning-up"},
    count = 2,
    energy_required = 2,
    ingredients = {{{"galvanized-panel", 3}, {"water", 25}}, {{"pipe", 2}, {"water", 25}}},
    scrap_types = { { "metal-scrap", 1 } },
    scrap_yield = 2
  }

  tune_up_data.recipes["linkages"] = {
    categories={"tuning-up"},
    count = 3,
    energy_required = 2,
    ingredients = {{{"spring", 2}}, {{"brass-plate", 3}}},
    scrap_types = { { "mechanical-scrap", 1 } },
    scrap_yield = 2
  }

  tune_up_data.recipes["flywheel"] = {
    categories={"tuning-up"},
    count = 30,
    energy_required = 30,
    ingredients = { { { "uranium-238", 1 } } },
    scrap_types = { { "metal-scrap", 1 } },
    scrap_yield = 8
  }

  tune_up_data.recipes["hardened-hull"] = {
    categories={"tuning-up"},
    count = mods["space-age"] and 5 or 1,
    energy_required = mods["space-age"] and 10 or 2,
    ingredients = { { { "invar-plate", 5 }, { "tungsten-plate", 1 } }, { { "galvanized-panel", 15 }, { "tungsten-plate", 1 } }, { { "galvanized-steel-plate", 5 }, { "tungsten-plate", 1 } }, { { "galvanized-panel", 5 } } },
    scrap_types = { { "volcanic-scrap", 1 }, { "metal-scrap", 2 }, { "structural-scrap", 4 } },
    scrap_limit = 2,
    scrap_yield = mods["space-age"] and 20 or 4
  }

  tune_up_data.recipes["fast-gearbox"] = {
    categories={"tuning-up"},
    count = 1,
    energy_required = 5,
    ingredients = { { { "bearing", 2 }, { "lubricant", 10 } } },
    scrap_types = { { "metal-scrap", 3 }, {"mechanical-scrap", 1} },
    scrap_yield = 6
  }

  tune_up_data.recipes["express-gearbox"] = {
    categories={"tuning-up"},
    count = (mods["space-age"] and misc.difficulty == 3) and 5 or 1,
    energy_required = (mods["space-age"] and misc.difficulty == 3) and 10 or 2,
    ingredients = { { { "spurving-bearing", 1 }, { "lubricant", 50 } }, { { "fast-gearbox", 1 }, { "electric-motor", 2 }, { "lubricant", 10 } }, { { "fast-gearbox", 1 }, { "semiboloid-stator", 2 }, { "lubricant", 10 } }, { { "fast-gearbox", 1 }, { "electronic-circuit", 2 }, { "lubricant", 10 } } },
    scrap_types = { { "mechanical-scrap", 1 } },
    scrap_yield = (mods["space-age"] and misc.difficulty == 3) and 32 or 16
  }

  tune_up_data.recipes["gyro"] = {
    categories={"tuning-up"},
    count = 2,
    energy_required = 10,
    ingredients = { { { "laser", 1 } }, { { "advanced-circuit", 3 } } },
    scrap_types = { { "robotic-scrap", 1 } },
    scrap_yield = 14
  }

  tune_up_data.recipes["complex-joint"] = {
    categories={"tuning-up"},
    count = 3,
    energy_required = 10,
    ingredients = { { { "differential-girdlespring", 2 } }, { { "motorized-arm", 2 }, { "linkages", 5 } }, { { "stepper-motor", 4 }, { "linkages", 9 } }, { { "fast-inserter", 2 }, { "linkages", 6 } } },
    scrap_types = { { "mechanical-scrap", 1 } },
    scrap_yield = 15
  }

  tune_up_data.recipes["electroplating-machine"] = {
    categories={"tuning-up"},
    count = 1,
    energy_required = 3,
    ingredients = { { { "advanced-circuit", 2 }, { "tinned-cable", 30 } }, { { "advanced-circuit", 5 } } },
    scrap_types = { { "electrical-scrap", 1 } },
    scrap_yield = 10
  }

  tune_up_data.recipes["advanced-electroplating-machine"] = {
    categories={"tuning-up"},
    count = 1,
    energy_required = 3,
    ingredients = { { { "electroplating-machine", 1 }, { "holmium-plate", 15 } }, { { "electroplating-machine", 1 }, { "processing-unit", 1 } } },
    scrap_types = { { "superconducting-scrap", 2 }, { "electronic-scrap", 1 } },
    scrap_yield = 25
  }

  tune_up_data.recipes["loadbearing-lattice"] = {
    categories={"tuning-up"},
    count = 6,
    energy_required = 15,
    ingredients = { { { "low-density-structure", 1 } } },
    scrap_types = { { "structural-scrap", 1 } },
    scrap_yield = 20
  }

  tune_up_data.recipes["malleable-logarithmic-casing"] = {
    categories={"tuning-up"},
    count = 1,
    energy_required = 0.5,
    ingredients = { { { "plastic-bar", mods["space-age"] and 3 or 2 } } },
    scrap_types = { { "metal-scrap", 1 } },
    scrap_yield = 1
  }

  tune_up_data.recipes["spurving-bearing"] = {
    categories={"tuning-up"},
    count = 1,
    energy_required = 5,
    ingredients = { { { "tungsten-plate", 2 }, { "brass-plate", 3 }, {"brass-balls", 2, "byproduct"} } },
    scrap_types = { { "volcanic-scrap", 2 }, { "metal-scrap", 1 } },
    scrap_yield = 8
  }
end

--assemblers are abstract, but you can't electroplate with a laser.
if misc.difficulty ~= 3 then
    rm.AddLaserMillData("galvanized-steel-plate", {helium=-1}, {helium=-1})
end

if mods["recycler"] then
    if misc.difficulty == 3 then
        data.raw.recipe["galvanized-steel-plate"].localised_description = {"recipe-description.hint-prodmod-only-salt"}

        --rm.AddProduct("galvanized-steel-plate", {type="item", name="galvanized-steel-plate", amount=0, ignored_by_productivity=1})
    else
        data.raw.recipe["galvanized-steel-plate"].allow_productivity = false
    end

    data.raw.item["galvanized-steel-plate"].localised_description = {"recipe-description.hint-nonstandard-recycling"}
    data.raw.item["galvanized-steel-plate"].auto_recycle = false

    data:extend({
        {
            type = "recipe",
            name = "galvanized-steel-plate-recycling",
            localised_name = {"recipe-name.recycling", {"item-name.galvanized-steel-plate"}},
            icons = {
                      {
                        icon = "__recycler__/graphics/icons/recycling.png",
                        icon_size = 64
                      },
                      {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/galvanized-steel-plate.png"),
                        icon_size = 64,
                        scale = 0.37
                      },
                      {
                        icon = "__recycler__/graphics/icons/recycling-top.png",
                        icon_size = 64
                      }
            },
            categories={"recycling"},
            ingredients = {
                {type="item", name="galvanized-steel-plate", amount=1}
            },
            results = {
                {type="item", name="steel-plate", amount=1, independent_probability = 0.75},
                {type="item", name=mods["scrap-industry"] and "zinc-scrap" or "zinc-ore", amount=1, independent_probability = 0.1}
            },
            energy_required = 1/16,
            allow_productivity = false,
            allow_quality = false, -- not lossy enough to be balanced against other recycling recipes
            enabled = true,
            hidden = true,
            allow_decomposition = false,
            unlock_results = false
        }
    })
else
end

if mods["space-age"] then
    --data.raw.item["brass-plate"].localised_description = {"recipe-description.hint-nonstandard-recycling"}
    --data.raw.item["zinc-plate"].localised_description = {"recipe-description.hint-nonstandard-recycling"}

    data.raw.item["brass-plate"].auto_recycle = false
    data:extend({
        {
            type = "recipe",
            name = "brass-plate-recycling",
            localised_name = {"recipe-name.recycling", {"item-name.brass-plate"}},
            icons = {
                      {
                        icon = "__recycler__/graphics/icons/recycling.png",
                        icon_size = 64
                      },
                      {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/brass-plate.png"),
                        icon_size = 64,
                        scale = 0.37
                      },
                      {
                        icon = "__recycler__/graphics/icons/recycling-top.png",
                        icon_size = 64
                      }
            },
            categories={"recycling"},
            ingredients = {
                {type="item", name="brass-plate", amount=1}
            },
            results = {
                {type="item", name=mods["scrap-industry"] and "brass-scrap" or "brass-precursor", amount=1, independent_probability = 0.25}
            },
            energy_required = 0.1,
            allow_productivity = false,
            enabled = true,
            hidden = true,
            allow_decomposition = false,
            unlock_results = false
        },
        {
            type = "recipe",
            name = "brass-separation",
            icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/brass-separation.png"),
            icon_size = 64,
            categories={"centrifuging"},
            ingredients = {
                {type="item", name=mods["scrap-industry"] and "brass-scrap" or "brass-precursor", amount=1}
            },
            results = {
                {type="item", name=mods["scrap-industry"] and "copper-scrap" or "copper-ore", amount=1, independent_probability = 0.03},
                {type="item", name=mods["scrap-industry"] and "zinc-scrap" or "zinc-ore", amount=1, independent_probability = 0.03}
            },
            subgroup = "fulgora-processes",
            order = "a[trash]-ab",
            energy_required = 0.125,
            auto_recycle = false,
            allow_productivity = false,
            allow_quality = false,
            allow_decomposition = false,
            unlock_results = false
        },
        {
            type = "recipe",
            name = "brassteroid-crushing",
            icon = "__pf-sa-compat__/graphics/icons/brassteroid-crushing.png",
            icon_size = 64,
            subgroup = "space-crushing",
            order = "b-a-d",
            categories={"crushing"},
            ingredients = {
                {type="item", name="brass-asteroid-chunk", amount=1, ignored_by_stats=1},
            },
            results = {
                {type="item", name="brass-precursor", amount=10},
                {type="item", name="brass-asteroid-chunk", amount=1, independent_probability=0.3, ignored_by_stats=1}
            },
            energy_required = 2,
            auto_recycle = false,
            allow_productivity = true,
            allow_decomposition = false,
            enabled = false
        },
        {
            type = "recipe",
            name = "advanced-brassteroid-crushing",
            icon = "__pf-sa-compat__/graphics/icons/advanced-brassteroid-crushing.png",
            icon_size = 64,
            subgroup = "space-crushing",
            order = "fa",
            categories={"crushing"},
            ingredients = {
                {type="item", name="brass-asteroid-chunk", amount=1, ignored_by_stats=1},
            },
            results = (mods["IfNickelMk2"] and misc.difficulty == 3) and {
                {type="item", name="malachite", amount=3},
                {type="item", name="sphalerite", amount=2},
                {type="item", name="brass-asteroid-chunk", amount=1, independent_probability=0.1, ignored_by_stats=1}
            } or {
                {type="item", name="copper-ore", amount=3},
                {type="item", name="zinc-ore", amount=2},
                {type="item", name="brass-asteroid-chunk", amount=1, independent_probability=0.1, ignored_by_stats=1}
            },
            energy_required = 5,
            auto_recycle = false,
            allow_productivity = true,
            allow_decomposition = false,
            enabled = false
        },
        {
            type = "recipe",
            name = "brassteroid-reprocessing",
            icon = "__pf-sa-compat__/graphics/icons/brassteroid-reprocessing.png",
            icon_size = 64,
            subgroup = "space-crushing",
            order = "b-b-d",
            categories={"crushing"},
            ingredients = {
                {type="item", name="brass-asteroid-chunk", amount=1},
            },
            results = {
                --to be computed in pf-sa-compat
            },
            energy_required = 2,
            allow_productivity = true,
            allow_decomposition = false,
            enabled = false
        },
        {
            type = "recipe",
            name = "molten-zinc-from-sphalerite",
            icon = "__pf-sa-compat__/graphics/icons/molten-zinc-from-sphalerite.png",
            icon_size = 64,
            subgroup = "vulcanus-processes",
            order = "a[melting]-aa",
            categories={"metallurgy"},
            ingredients = {
                {type="item", name="sphalerite", amount=50},
                {type="item", name="calcite", amount=1}
            },
            results = {
                {type="fluid", name="molten-zinc", amount=450, fluidbox_multiplier=10},
                {type="fluid", name="molten-iron", amount=50, fluidbox_multiplier=10},
                {type="item", name="sulfur", amount=10}
            },
            energy_required = 32,
            auto_recycle = false,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "zinc-ore-melting",
            icon = "__pf-sa-compat__/graphics/icons/zinc-ore-melting.png",
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "vulcanus-processes",
            order = "a[melting]-d",
            categories={"metallurgy"},
            ingredients = {
                {type="item", name="zinc-ore", amount=50},
                {type="item", name="calcite", amount=1}
            },
            results = {
                {type="fluid", name="molten-zinc", amount=500, fluidbox_multiplier=10}
            },
            energy_required = 16,
            auto_recycle = false,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "molten-zinc-from-lava",
            icon = "__pf-sa-compat__/graphics/icons/molten-zinc-from-lava.png",
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "vulcanus-processes",
            order = "a[melting]-a[lava-c]",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="lava", amount=500, fluidbox_multiplier=10},
                {type="item", name="calcite", amount=1}
            },
            results = {
                {type="fluid", name="molten-zinc", amount=250, fluidbox_multiplier=10},
                {type="item", name="stone", amount=15},
            },
            energy_required = 16,
            auto_recycle = false,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "casting-zinc",
            icon = misc.VariableGraphicsPath("__pf-sa-compat__/graphics", "icons/casting-zinc.png"),
            icon_size = 64,
            subgroup = "vulcanus-processes",
            order = "b[casting]-ba",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=20, fluidbox_multiplier=10},
            },
            results = {
                {type="item", name="zinc-plate", amount=2}
            },
            energy_required = 3.2,
            auto_recycle = false,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "casting-brass",
            icon = misc.VariableGraphicsPath("__pf-sa-compat__/graphics", "icons/casting-brass.png"),
            icon_size = 64,
            subgroup = "vulcanus-processes",
            order = "b[casting]-bb",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=6, fluidbox_multiplier=10},
                {type="fluid", name="molten-copper", amount=6, fluidbox_multiplier=10},
            },
            results = {
                {type="item", name="brass-plate", amount=2}
            },
            energy_required = 3.2,
            auto_recycle = false,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "hot-dip-galvanized-steel",
            icon = misc.VariableGraphicsPath("__pf-sa-compat__/graphics", "icons/hot-dip-galvanized-steel.png"),
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "vulcanus-processes",
            order = "b[casting]-ca",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=10, fluidbox_multiplier=10},
                {type="item", name="steel-plate", amount=1},
            },
            results = {
                {type="item", name="galvanized-steel-plate", amount=1}
            },
            localised_description = {"recipe-description.hint-no-foundry-productivity"},
            maximum_productivity = 0,
            auto_recycle = false,
            energy_required = 2,
            enabled = false
        },
        {
            type = "recipe",
            name = "zinc-bacteria",
            icon = "__pf-sa-compat__/graphics/icons/zinc-bacteria.png",
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "agriculture-processes",
            order = "e[bacteria]-a[bacteria]-c",
            categories={"organic"},
            ingredients = {
                {type="item", name="copper-bacteria", amount=3},
                {type="item", name="philosophers-hormone", amount=1},
            },
            results = {
                {type="item", name="zinc-bacteria", amount=3, always_fresh=true}
            },
            auto_recycle = false,
            energy_required = 2,
            allow_productivity = true,
            enabled = false,
            crafting_machine_tint =
            {
              primary = {1, 1, 1, 1},
              secondary = {0.8, 0.8, 0.8, 1},
            }

        }
    })

    if mods["Age-of-Production"] then
        data:extend({
            {
                type = "recipe",
                name = "ammoniacal-zinc-synthesis",
                icons = {
                    {
                        icon = "__space-age__/graphics/icons/fluid/ammoniacal-solution.png",
                        icon_size = 64
                    },
                    {
                        icon = "__BrassTacksMk2__/graphics/icons/zinc-ore.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {0, 8}
                    }
                },
                subgroup = "raw-material",
                order = "n",
                categories={"synthesis"},
                ingredients = {
                    {type="item", name="carbon", amount=5},
                    {type="fluid", name="ammoniacal-solution", amount=100},
                    {type="fluid", name="petroleum-gas", amount=25},
                },
                results = {
                    {type="item", name="zinc-ore", amount=5}
                },
                auto_recycle = false,
                energy_required = 15,
                enabled = false
            }
        })
    end

    if mods["castra"] then
        data:extend({
            {
                type = "recipe",
                name = "bullet-casing-sorting",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/brass-plate.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__BrassTacksMk2__/graphics/icons/ancient-military-wreckage.png",
                        icon_size = 64
                    }
                },
                subgroup = "castra-processes",
                order = "aa",
                categories={"crafting"},
                ingredients = {
                    {type="item", name="ancient-military-wreckage", amount=1}
                },
                results = {
                    {type="item", name="brass-plate", amount=2}
                },
                auto_recycle = false,
                energy_required = 2,
                enabled = false
            },
            {
                type = "recipe",
                name = "ancient-military-wreckage-recycling",
                localised_name = {"recipe-name.recycling", {"item-name.ancient-military-wreckage"}},
                icons = {
                        {
                            icon = "__recycler__/graphics/icons/recycling.png",
                            icon_size = 64
                        },
                        {
                            icon = "__BrassTacksMk2__/graphics/icons/ancient-military-wreckage.png",
                            icon_size = 64
                        },
                        {
                            icon = "__recycler__/graphics/icons/recycling-top.png",
                            icon_size = 64
                        }
                },
                categories={"recycling-or-hand-crafting"},
                ingredients = {
                    {type="item", name="ancient-military-wreckage", amount=1}
                },
                results = {
                    {type="item", name="brass-plate", amount=1, extra_count_fraction = 0.75},
                    {type="item", name="gunpowder", amount=1, independent_probability = 0.25},
                    {type="item", name="millerite", amount=1, independent_probability = 0.18},
                    {type="item", name=mods["IfNickelMk2"] and "cst-nickel-plate" or "nickel-plate", amount=1, independent_probability = 0.16},
                    {type="item", name="engine-unit", amount=1, independent_probability = 0.03},
                    {type="item", name="electric-engine-unit", amount=1, independent_probability = 0.03},
                    {type="item", name="steel-plate", amount=1, independent_probability = 0.02},
                    {type="item", name="castra-data", amount=1, independent_probability = 0.01},
                    {type="item", name="explosive-cannon-shell", amount=1, independent_probability = 0.01},
                    {type="item", name="land-mine", amount=1, independent_probability = 0.01},
                    {type="item", name="submachine-gun", amount=1, independent_probability = 0.01},
                    {type="item", name="rocket-launcher", amount=1, independent_probability = 0.01},
                },
                bespoke = "ancient-military-wreckage",
                auto_recycle = false,
                energy_required = 2,
                subgroup = "castra-processes",
                order = "ab",
                enabled = false,
                allow_productivity = false,
                allow_decomposition = false,
                unlock_results = false
            },
            {
                type = "recipe",
                name = "blast-galvanized-steel-plate",
                localised_description = {"recipe-description.blast-galvanizing"},
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/galvanized-steel-plate.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__base__/graphics/icons/explosives.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, 8}
                    }
                },
                subgroup = (misc.difficulty == 3) and "electroplating" or "raw-material",
                order = (misc.difficulty == 3) and "d3" or "a[smelting]-ca",
                categories = (misc.difficulty == 3) and {"electroplating", "castra-forge"} or {"advanced-crafting", "castra-forge"},
                ingredients = {
                    {type="item", name="steel-plate", amount=1},
                    {type="item", name=mods["IfNickelMk2"] and "cst-nickel-plate" or "nickel-plate", amount=3},
                    {type="item", name="gunpowder", amount=3},
                },
                results = {
                    {type="item", name="galvanized-steel-plate", amount=1, independent_probability=0.5},
                    {type="item", name="ancient-military-wreckage", amount=1, independent_probability=0.01}
                },
                auto_recycle = false,
                energy_required = 1,
                enabled = false
            }
        })
    end

    if mods["planet-muluna"] then
        local carbon_bearing = table.deepcopy(data.raw.recipe["bearing"])
        carbon_bearing.name = "bearing-from-carbon"
        carbon_bearing.auto_recycle = false
        carbon_bearing.icons = {
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/bearing.png"),
                icon_size = 64
            },
            {
                icon = "__space-age__/graphics/icons/carbon.png",
                icon_size = 64,
                shift = {8, -8},
                scale = 0.25
            }
        }
        rm.ReplaceIngredientProportional(carbon_bearing, "lubricant", "carbon", 0.2)
        data:extend({carbon_bearing})
    end
end

if misc.difficulty == 1 then
    return
end

data:extend({
    {
        type = "recipe",
        name = "pipe-flange",
        categories={"crafting"},
        ingredients = {
            {type="item", name="brass-plate", amount=2}
        },
        results = {
            {type="item", name="pipe-flange", amount=1}
        },
        energy_required = 2,
        lasermill_vanilla = {helium = -1},
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "flywheel",
        categories={"crafting"},
        ingredients = {
            {type="item", name="iron-gear-wheel", amount=1},
            {type="item", name="zinc-plate", amount=3}
        },
        results = {
            {type="item", name="flywheel", amount=1}
        },
        energy_required = 1,
        lasermill_vanilla = {helium = -1},
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "hardened-hull",
        categories = mods["space-age"] and {"crafting", "metallurgy"} or {"crafting"},
        ingredients = {
            {type="item", name="galvanized-steel-plate", amount=1},
            {type="item", name="brass-plate", amount=3},
            {type="item", name="iron-plate", amount=1},
        },
        results = {
            {type="item", name="hardened-hull", amount=1}
        },
        lasermill_vanilla = {helium = -1},
        lasermill_dlc = {helium = -1},
        energy_required = 2,
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "linkages",
        categories={"crafting"},
        ingredients = {
            {type="item", name="brass-plate", amount=2},
            {type="item", name="iron-stick", amount=3},
        },
        results = {
            {type="item", name="linkages", amount=2}
        },
        energy_required = 1,
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = true
    },
    {
        type = "recipe",
        name = "fast-gearbox",
        categories={"crafting"},
        ingredients = gearbox_ingredients,
        results = {
            {type="item", name="fast-gearbox", amount=misc.difficulty==2 and 2 or 1}
        },
        energy_required = misc.difficulty==2 and 3 or 1.5,
        lasermill_dlc = {helium = -1},
        allow_productivity = false,
        enabled = false
    },
    {
        type = "recipe",
        name = "express-gearbox",
        categories={"crafting-with-fluid"},
        ingredients = {
            {type="fluid", name="lubricant", amount=15},
            {type="item", name="fast-gearbox", amount=1},
            {type="item", name="iron-gear-wheel", amount=5},
            {type="item", name="bearing", amount=2},
            {type="item", name="flywheel", amount=1}
        },
        results = {
            {type="item", name="express-gearbox", amount=1}
        },
        energy_required = 3,
        lasermill_dlc = {helium = -1},
        allow_productivity = false,
        enabled = false
    },
    {
        type = "recipe",
        name = "complex-joint",
        categories={"crafting-with-fluid"},
        ingredients = {
            {type="fluid", name="lubricant", amount=5},
            {type="item", name="linkages", amount=8},
            {type="item", name="bearing", amount=1},
            {type="item", name="plastic-bar", amount=4}
        },
        results = {
            {type="item", name="complex-joint", amount=1}
        },
        energy_required = 4,
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "gyro",
        categories={"crafting"},
        ingredients = {
            {type="item", name="flywheel", amount=1},
            {type="item", name="bearing", amount=2},
            {type="item", name="iron-gear-wheel", amount=2},
            {type="item", name="electronic-circuit", amount=2}
        },
        results = {
            {type="item", name="gyro", amount=1}
        },
        energy_required = 4,
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    }
})

if mods["space-age"] then
    data:extend({
        {
            type = "recipe",
            name = "casting-flywheel",
            icon = misc.VariableGraphicsPath("__pf-sa-compat__/graphics", "icons/casting-flywheel.png"),
            icon_size = 64,
            subgroup = "vulcanus-processes",
            order = "b[casting]-da",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=20},
                {type="item", name="iron-gear-wheel", amount=1},
            },
            results = {
                {type="item", name="flywheel", amount=1}
            },
            auto_recycle = false,
            energy_required = 1,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "casting-pipe-flange",
            icon = misc.VariableGraphicsPath("__pf-sa-compat__/graphics", "icons/casting-pipe-flange.png"),
            icon_size = 64,
            subgroup = "vulcanus-processes",
            order = "b[casting]-ha",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=5},
                {type="fluid", name="molten-copper", amount=5},
            },
            results = {
                {type="item", name="pipe-flange", amount=1}
            },
            auto_recycle = false,
            energy_required = 2,
            allow_productivity = true,
            enabled = false
        }
    })

    if mods["castra"] then
        data:extend({
            {
                type = "recipe",
                name = "flywheel-nickel",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/flywheel.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__castra__/graphics/icons/nickel-plate.png",
                        icon_size = 64,
                        icon_mipmaps = 4,
                        scale = 0.25,
                        shift = {8, 8}
                    }
                },
                subgroup = "castra-processes",
                order = "ad",
                categories={"crafting"},
                ingredients = {
                    {type="item", name="iron-gear-wheel", amount=1},
                    {type="item", name=mods["IfNickelMk2"] and "cst-nickel-plate" or "nickel-plate", amount=5},
                },
                results = {
                    {type="item", name="flywheel", amount=1}
                },
                lasermill_dlc = {helium=-1, unlock="millerite-processing"},
                auto_recycle = false,
                energy_required = 2,
                allow_productivity = true,
                enabled = false
            },
            {
                type = "recipe",
                name = "hardened-hull-nickel",
                icons = {
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/hardened-hull.png"),
                        icon_size = 64
                    },
                    {
                        icon = "__castra__/graphics/icons/nickel-plate.png",
                        icon_size = 64,
                        icon_mipmaps = 4,
                        scale = 0.25,
                        shift = {8, 8}
                    }
                },
                subgroup = "castra-processes",
                order = "ad",
                categories={"crafting", "metallurgy"},
                ingredients = {
                    {type="item", name="galvanized-steel-plate", amount=1},
                    {type="item", name="brass-plate", amount=3},
                    {type="item", name="iron-plate", amount=1}
                },
                results = {
                    {type="item", name="hardened-hull", amount=1}
                },
                lasermill_dlc = {helium=-1, unlock="millerite-processing"},
                auto_recycle = false,
                energy_required = 5,
                allow_productivity = true,
                enabled = false
            }
        })

        if mods["IfNickelMk2"] then
            rm.ReplaceIngredientProportional("hardened-hull-nickel", "iron-plate", "invar-plate")
            rm.ReplaceIngredientProportional("hardened-hull-nickel", "galvanized-steel-plate", "cst-nickel-plate", 4)

            data.raw.recipe["flywheel-nickel"].localised_name = {"recipe-name.flywheel-cobalt"}
            data.raw.recipe["hardened-hull-nickel"].localised_name = {"recipe-name.hardened-hull-cobalt"}
        else
            rm.ReplaceIngredientProportional("hardened-hull-nickel", "iron-plate", "nickel-plate", 2)
        end
    end

    if mods["planet-muluna"] then
        local carbon_joint = table.deepcopy(data.raw.recipe["complex-joint"])
        carbon_joint.name = "complex-joint-from-carbon"
        carbon_joint.auto_recycle = false
        carbon_joint.icons = {
            {
                icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/complex-joint.png"),
                icon_size = 64
            },
            {
                icon = "__space-age__/graphics/icons/carbon.png",
                icon_size = 64,
                shift = {8, -8},
                scale = 0.25
            }
        }
        rm.ReplaceIngredientProportional(carbon_joint, "lubricant", "carbon", 0.2)

        data:extend({carbon_joint})
    end
end

if misc.difficulty == 2 then
    return
end

data:extend({
    {
        type = "recipe",
        name = "electroplating-machine",
        categories = mods["space-age"] and {"crafting", "electromagnetics"} or {"crafting"},
        ingredients = {
            {type="item", name="pipe", amount=10},
            {type="item", name="steel-plate", amount=5},
            {type="item", name="electronic-circuit", amount=5},
            {type="item", name="copper-plate", amount=20},
        },
        results = {
            {type="item", name="electroplating-machine", amount=1}
        },
        energy_required = 1,
        allow_productivity = false,
        enabled = false
    },
    {
        type = "recipe",
        name = "advanced-electroplating-machine",
        categories = mods["space-age"] and {"electromagnetics"} or {"crafting"},
        ingredients = mods["space-age"] and {
            {type="item", name="electroplating-machine", amount=1},
            {type="fluid", name="electrolyte", amount=50},
            {type="item", name="pump", amount=5},
            {type="item", name="supercapacitor", amount=10},
            {type="item", name="processing-unit", amount=5}
        } or {
            {type="item", name="electroplating-machine", amount=1},
            {type="item", name="pump", amount=5},
            {type="item", name="hardened-hull", amount=5},
            {type="item", name="advanced-circuit", amount=20}
        },
        results = {
            {type="item", name="advanced-electroplating-machine", amount=1}
        },
        energy_required = 1,
        allow_productivity = false,
        enabled = false,
        surface_conditions = mods["space-age"] and {
            {
                property = "magnetic-field",
                min = 99,
                max = 99
            }
        } or nil,
    },
    {
        type = "recipe",
        name = "depleted-zinc-salt-reprocessing",
        categories={"electroplating"},
        icon = "__BrassTacksMk2__/graphics/vector/icons/depleted-zinc-salts.png",
        icon_size = 64,
        subgroup = "electroplating",
        order = "z",
        ingredients = {
            {type="fluid", name="depleted-zinc-salts", amount=300},
        },
        results = {
            {type="item", name=mods["scrap-industry"] and "zinc-scrap" or "zinc-ore", amount=1}
        },
        auto_recycle = false,
        energy_required = 8,
        allow_productivity = (not mods["space-age"]) and true or false,
        --effectively costless compared to prodmods in the machines doing the galvanizing.
        --also devalues the already-minor upgrade that is the advanced machine
        --too good in space age bc foundries are op
        enabled = false
    },
    {
        type = "recipe",
        name = "galvanized-panel",
        categories={"electroplating"},
        ingredients = {
            {type="item", name="iron-plate", amount=5},
            {type="item", name="zinc-plate", amount=1},
            {type="fluid", name="water", amount=25},
        },
        results = {
            {type="fluid", name="depleted-zinc-salts", amount=10},
            {type="item", name="galvanized-panel", amount=5, ignored_by_productivity=mods["recycler"] and 5 or 0},
        },
        main_product = "galvanized-panel",
        energy_required = 2,
        auto_recycle = false,
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "galvanized-rod",
        categories={"electroplating"},
        ingredients = {
            {type="item", name="iron-stick", amount=5},
            {type="item", name="zinc-plate", amount=1},
            {type="fluid", name="water", amount=25},
        },
        results = {
            {type="fluid", name="depleted-zinc-salts", amount=10},
            {type="item", name="galvanized-rod", amount=5, ignored_by_productivity=mods["recycler"] and 5 or 0}
        },
        main_product = "galvanized-rod",
        energy_required = 2,
        auto_recycle = false,
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "galvanized-tubing",
        categories={"electroplating"},
        ingredients = {
            {type="item", name="pipe", amount=5},
            {type="item", name="zinc-plate", amount=1},
            {type="fluid", name="water", amount=25},
        },
        results = {
            {type="fluid", name="depleted-zinc-salts", amount=10},
            {type="item", name="galvanized-tubing", amount=5, ignored_by_productivity=mods["recycler"] and 5 or 0}
        },
        main_product = "galvanized-tubing",
        energy_required = 4,
        auto_recycle = false,
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "malleable-logarithmic-casing",
        categories={"crafting"},
        ingredients = {
            {type="item", name="galvanized-panel", amount=2},
            {type="item", name="galvanized-rod", amount=2},
        },
        results = {
            {type="item", name="malleable-logarithmic-casing", amount=1}
        },
        energy_required = 1,
        lasermill_vanilla = {helium = -1},
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    },
    {
        type = "recipe",
        name = "loadbearing-lattice",
        categories={"crafting"},
        ingredients = {
            {type="item", name="galvanized-steel-plate", amount=1},
            {type="item", name="galvanized-panel", amount=1},
            {type="item", name="galvanized-rod", amount=4},
        },
        results = {
            {type="item", name="loadbearing-lattice", amount=1}
        },
        energy_required = 2,
        lasermill_vanilla = {helium = -1},
        lasermill_dlc = {helium = -1},
        allow_productivity = true,
        enabled = false
    }
})

rm.AddIngredient("complex-joint", "galvanized-rod", 8)
rm.AddIngredient("complex-joint-from-carbon", "galvanized-rod", 8)

if mods["space-age"] then
    data.raw.recipe["hot-dip-galvanized-steel"].subgroup = "electroplating"
    data.raw.recipe["hot-dip-galvanized-steel"].order = "d2"

    if mods["castra"] then
        data.raw.recipe["blast-galvanized-steel-plate"].subgroup = "electroplating"
        data.raw.recipe["blast-galvanized-steel-plate"].order = "d3"
    end

    data:extend({
        {
            type = "recipe",
            name = "spurving-bearing",
            categories={"metallurgy"},
            surface_conditions =
            {
              {
                property = "pressure",
                min = 4000,
                max = 4000
              }
            },
            ingredients = {
                {type="item", name="tungsten-plate", amount=5},
                {type="item", name="bearing", amount=1},
                {type="item", name="brass-balls", amount=12},
            },
            results = {
                {type="item", name="spurving-bearing", amount=1}
            },
            energy_required = 6,
            allow_productivity = true,
            enabled = false
        },
        {
            type = "recipe",
            name = "hot-dip-galvanized-panel",
            icon = "__pf-sa-compat__/graphics/icons/hot-dip-galvanized-panel.png",
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "electroplating",
            order = "a2",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=10, fluidbox_multiplier=10},
                {type="item", name="iron-plate", amount=5},
            },
            results = {
                {type="item", name="galvanized-panel", amount=5}
            },
            localised_description = {"recipe-description.hint-no-foundry-productivity"},
            maximum_productivity = 0,
            auto_recycle = false,
            energy_required = 2,
            enabled = false
        },
        {
            type = "recipe",
            name = "hot-dip-galvanized-rod",
            icon = "__pf-sa-compat__/graphics/icons/hot-dip-galvanized-rod.png",
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "electroplating",
            order = "b2",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=10, fluidbox_multiplier=10},
                {type="item", name="iron-stick", amount=5},
            },
            results = {
                {type="item", name="galvanized-rod", amount=5}
            },
            localised_description = {"recipe-description.hint-no-foundry-productivity"},
            maximum_productivity = 0,
            auto_recycle = false,
            energy_required = 2,
            enabled = false
        },
        {
            type = "recipe",
            name = "hot-dip-galvanized-tubing",
            icon = "__pf-sa-compat__/graphics/icons/hot-dip-galvanized-tubing.png",
            icon_size = 64,
            icon_mipmaps = 4,
            subgroup = "electroplating",
            order = "c2",
            categories={"metallurgy"},
            ingredients = {
                {type="fluid", name="molten-zinc", amount=10, fluidbox_multiplier=10},
                {type="item", name="pipe", amount=5},
            },
            results = {
                {type="item", name="galvanized-tubing", amount=5}
            },
            localised_description = {"recipe-description.hint-no-foundry-productivity"},
            maximum_productivity = 0,
            auto_recycle = false,
            energy_required = 2,
            enabled = false
        },
    })

    if mods["castra"] then
        data:extend({
            {
                type = "recipe",
                name = "blast-galvanized-panel",
                localised_description = {"recipe-description.blast-galvanizing"},
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-panel.png",
                        icon_size = 64
                    },
                    {
                        icon = "__base__/graphics/icons/explosives.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, 8}
                    }
                },
                subgroup = "electroplating",
                order = "a3",
                categories={"electroplating", "castra-forge"},
                ingredients = {
                    {type="item", name="iron-plate", amount=1},
                    {type="item", name=mods["IfNickelMk2"] and "cst-nickel-plate" or "nickel-plate", amount=1},
                    {type="item", name="gunpowder", amount=1},
                },
                results = {
                    {type="item", name="galvanized-panel", amount=1, independent_probability=0.5},
                    {type="item", name="ancient-military-wreckage", amount=1, independent_probability=0.005}
                },
                auto_recycle = false,
                energy_required = 0.5,
                enabled = false
            },
            {
                type = "recipe",
                name = "blast-galvanized-rod",
                localised_description = {"recipe-description.blast-galvanizing"},
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-rod.png",
                        icon_size = 64
                    },
                    {
                        icon = "__base__/graphics/icons/explosives.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, 8}
                    }
                },
                subgroup = "electroplating",
                order = "b3",
                categories={"electroplating", "castra-forge"},
                ingredients = {
                    {type="item", name="iron-stick", amount=1},
                    {type="item", name=mods["IfNickelMk2"] and "cst-nickel-plate" or "nickel-plate", amount=1},
                    {type="item", name="gunpowder", amount=1},
                },
                results = {
                    {type="item", name="galvanized-rod", amount=1, independent_probability=0.5},
                    {type="item", name="ancient-military-wreckage", amount=1, independent_probability=0.005}
                },
                auto_recycle = false,
                energy_required = 0.5,
                enabled = false
            },
            {
                type = "recipe",
                name = "blast-galvanized-tubing",
                localised_description = {"recipe-description.blast-galvanizing"},
                icons = {
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-tubing.png",
                        icon_size = 64
                    },
                    {
                        icon = "__base__/graphics/icons/explosives.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, 8}
                    }
                },
                subgroup = "electroplating",
                order = "c3",
                categories={"electroplating", "castra-forge"},
                ingredients = {
                    {type="item", name="pipe", amount=1},
                    {type="item", name=mods["IfNickelMk2"] and "cst-nickel-plate" or "nickel-plate", amount=1},
                    {type="item", name="gunpowder", amount=1},
                },
                results = {
                    {type="item", name="galvanized-tubing", amount=1, independent_probability=0.5},
                    {type="item", name="ancient-military-wreckage", amount=1, independent_probability=0.005}
                },
                auto_recycle = false,
                energy_required = 0.5,
                enabled = false
            }
        })
    end
end

if mods["bztin"] and data.raw.item["tinned-cable"] then
    data.raw.recipe["tinned-cable"].categories={"electroplating"}
    data.raw.recipe["tinned-cable"].allow_productivity = true
    data.raw.recipe["tinned-cable"].auto_recycle = false
    data.raw.item["tinned-cable"].auto_recycle = false
end

if mods["recycler"] then
    data.raw.recipe["galvanized-panel"].localised_description = {"recipe-description.hint-prodmod-only-salt"}
    data.raw.recipe["galvanized-rod"].localised_description = {"recipe-description.hint-prodmod-only-salt"}
    data.raw.recipe["galvanized-tubing"].localised_description = {"recipe-description.hint-prodmod-only-salt"}

    data.raw.item["galvanized-panel"].localised_description = {"recipe-description.hint-nonstandard-recycling"}
    data.raw.item["galvanized-rod"].localised_description = {"recipe-description.hint-nonstandard-recycling"}
    data.raw.item["galvanized-tubing"].localised_description = {"recipe-description.hint-nonstandard-recycling"}

    --rm.AddProduct("galvanized-panel", {type="item", name="galvanized-panel", amount=0, ignored_by_productivity=1})
    --rm.AddProduct("galvanized-rod", {type="item", name="galvanized-rod", amount=0, ignored_by_productivity=1})
    --rm.AddProduct("galvanized-tubing", {type="item", name="galvanized-tubing", amount=0, ignored_by_productivity=1})

    data:extend({
        {
            type = "recipe",
            name = "galvanized-panel-recycling",
            localised_name = {"recipe-name.recycling", {"item-name.galvanized-panel"}},
            icons = {
                    {
                        icon = "__recycler__/graphics/icons/recycling.png",
                        icon_size = 64
                      },
                      {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-panel.png",
                        icon_size = 64,
                        scale = 0.37
                      },
                      {
                        icon = "__recycler__/graphics/icons/recycling-top.png",
                        icon_size = 64
                      }
            },
            categories={"recycling"},
            ingredients = {
                {type="item", name="galvanized-panel", amount=1}
            },
            results = {
                {type="item", name="iron-plate", amount=1, independent_probability = 0.75},
                {type="item", name=mods["scrap-industry"] and "zinc-scrap" or "zinc-ore", amount=1, independent_probability = 0.02}
            },
            bespoke = "galvanized-panel",
            energy_required = 1/16,
            allow_productivity = false,
            allow_quality = false, -- not lossy enough to be balanced against other recycling recipes
            hidden = true,
            allow_decomposition = false,
            unlock_results = false
        },
        {
            type = "recipe",
            name = "galvanized-rod-recycling",
            localised_name = {"recipe-name.recycling", {"item-name.galvanized-rod"}},
            icons = {
                    {
                        icon = "__recycler__/graphics/icons/recycling.png",
                        icon_size = 64
                      },
                      {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-rod.png",
                        icon_size = 64,
                        scale = 0.37
                      },
                      {
                        icon = "__recycler__/graphics/icons/recycling-top.png",
                        icon_size = 64
                      }
            },
            categories={"recycling"},
            ingredients = {
                {type="item", name="galvanized-rod", amount=1}
            },
            results = {
                {type="item", name="iron-stick", amount=1, independent_probability = 0.75},
                {type="item", name=mods["scrap-industry"] and "zinc-scrap" or "zinc-ore", amount=1, independent_probability = 0.02}
            },
            bespoke = "galvanized-rod",
            energy_required = 1/16,
            allow_productivity = false,
            allow_quality = false, -- not lossy enough to be balanced against other recycling recipes
            hidden = true,
            allow_decomposition = false,
            unlock_results = false
        },
        {
            type = "recipe",
            name = "galvanized-tubing-recycling",
            localised_name = {"recipe-name.recycling", {"item-name.galvanized-tubing"}},
            icons = {
                    {
                        icon = "__recycler__/graphics/icons/recycling.png",
                        icon_size = 64
                      },
                      {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/galvanized-tubing.png",
                        icon_size = 64,
                        scale = 0.37
                      },
                      {
                        icon = "__recycler__/graphics/icons/recycling-top.png",
                        icon_size = 64
                      }
            },
            categories={"recycling"},
            ingredients = {
                {type="item", name="galvanized-tubing", amount=1}
            },
            results = {
                {type="item", name="pipe", amount=1, independent_probability = 0.75},
                {type="item", name=mods["scrap-industry"] and "zinc-scrap" or "zinc-ore", amount=1, independent_probability = 0.02}
            },
            bespoke = "galvanized-tubing",
            energy_required = 1/16,
            allow_productivity = false,
            allow_quality = false, -- not lossy enough to be balanced against other recycling recipes
            hidden = true,
            allow_decomposition = false,
            unlock_results = false
        }
    })

    if mods["bztin"] and data.raw.item["tinned-cable"] then
        data.raw.recipe["tinned-cable"].localised_description = {"recipe-description.hint-prodmod-only-organotins"}
        data.raw.recipe["tinned-cable"].auto_recycle = false

        data.raw.item["tinned-cable"].localised_description = {"recipe-description.hint-nonstandard-recycling"}
        data.raw.item["tinned-cable"].auto_recycle = false

        data:extend({
            {
                type = "recipe",
                name = "tinned-cable-recycling",
                localised_name = {"recipe-name.recycling", {"item-name.tinned-cable"}},
                icons = {
                        {
                            icon = "__recycler__/graphics/icons/recycling.png",
                            icon_size = 64
                          },
                          {
                            icon = "__bztin__/graphics/icons/tinned-cable.png",
                            icon_size = 64,
                            icon_mipmaps = 4,
                            scale = 0.37
                          },
                          {
                            icon = "__recycler__/graphics/icons/recycling-top.png",
                            icon_size = 64
                          }
                },
                categories={"recycling"},
                ingredients = {
                    {type="item", name="tinned-cable", amount=1}
                },
                results = {
                    {type="item", name="copper-cable", amount=1, independent_probability=0.7},
                    {type="item", name="tin-ore", amount=1, independent_probability = 0.005}
                },
                bespoke = "tinned-cable",
                energy_required = 1/32,
                allow_productivity = false,
                allow_quality = false, -- not lossy enough to be balanced against other recycling recipes
                hidden = true,
                allow_decomposition = false,
                unlock_results = false
            }
        })
        rm.AddProduct("tinned-cable", {type="item", name="tinned-cable", amount=0, ignored_by_productivity=8})
    end
else
end

if mods["LunarLandings"] or mods["planet-muluna"] then
    data:extend({
        {
            type = "recipe",
            name = "skyseeker-armature",
            energy_required = 10,
            categories={"crafting"},
            ingredients = {
                {type="item", name="electric-engine-unit", amount=2},
                {type="item", name="low-density-structure", amount=1},
                {type="item", name="bearing", amount=4}
            },
            results = {
                {type="item", name="skyseeker-armature", amount=1}
            },
            enabled = false
        }
    })
end
