local rm = require("__pf-functions__/recipe-manipulation")
local tm = require("__pf-functions__/technology-manipulation")
local misc = require("__pf-functions__/misc")

if mods["se-space-trains"] then
    if misc.difficulty > 1 then
        rm.AddIngredient("space-locomotive", "gyro", 10)
        rm.AddIngredient("space-cargo-wagon", "gyro", 10)
        rm.AddIngredient("space-fluid-wagon", "gyro", 10)

        if #data.raw.recipe["space-locomotive"].ingredients > 5 then
            rm.RemoveIngredient("space-locomotive", "steel-plate", 99999)
            rm.RemoveIngredient("space-cargo-wagon", "steel-plate", 99999)
            rm.RemoveIngredient("space-fluid-wagon", "steel-plate", 99999)
        end
    end
end

if mods["deadlock-beltboxes-loaders"] then
    if misc.difficulty == 1 then
        if mods["space-age"] then
            rm.AddIngredient("turbo-belt-beltbox", "bearing", 20)
            rm.AddIngredient("turbo-belt-loader", "bearing", 10)
            rm.AddIngredient("turbo-belt-beltbox", "iron-gear-wheel", 35)
        else
            rm.AddIngredient("express-belt-beltbox", "bearing", 10)
            rm.AddIngredient("express-belt-loader", "bearing", 5)
        end
    else
        if mods["space-age"] then
            if rm.GetIngredientCount("turbo-transport-belt-beltbox", "electric-engine-unit") == 0 then
                rm.AddIngredient("turbo-transport-belt-beltbox", "electric-engine-unit", 5)
            end
        else
            if rm.GetIngredientCount("express-transport-belt-beltbox", "electric-engine-unit") == 0 then
                rm.AddIngredient("express-transport-belt-beltbox", "electric-engine-unit", 2)
            end
        end

        rm.ReplaceIngredientProportional("transport-belt-beltbox", "iron-gear-wheel", "linkages")
        rm.AddIngredient("transport-belt-loader", "flywheel", 5)
        rm.ReplaceIngredientProportional("fast-transport-belt-beltbox", "iron-gear-wheel", "fast-gearbox", 0.2)
        rm.ReplaceIngredientProportional("fast-transport-belt-loader", "iron-gear-wheel", "fast-gearbox", 0.2)
        if not (mods["IfNickelMk2"] and mods["BrimStuffMk2"]) then
            if misc.difficulty == 2 then
                rm.AddIngredient("fast-transport-belt-loader", "galvanized-steel-plate", 2)
            else
                rm.AddIngredient("fast-transport-belt-loader", "malleable-logarithmic-casing", 3)
            end
            rm.AddIngredient("express-transport-belt-loader", "hardened-hull", 2)
        end

        if misc.difficulty == 2 and mods["space-age"] then
            rm.ReplaceIngredientProportional("express-transport-belt-beltbox", "iron-gear-wheel", "fast-gearbox", 0.2)
            rm.ReplaceIngredientProportional("express-transport-belt-loader", "iron-gear-wheel", "fast-gearbox", 0.266)
            rm.ReplaceIngredientProportional("turbo-transport-belt-beltbox", "iron-gear-wheel", "express-gearbox", 0.066)
            rm.AddIngredient("turbo-transport-belt-loader", "express-gearbox", 4)
            rm.AddIngredient("turbo-transport-belt-beltbox", "complex-joint", 8)
            if not mods["BrimStuffMk2"] then
                rm.AddIngredient("express-belt-beltbox", "bearing", 10)
                rm.AddIngredient("express-belt-loader", "bearing", 5)
            end
        else
            rm.AddIngredient("express-transport-belt-beltbox", "complex-joint", 4)
            rm.ReplaceIngredientProportional("express-transport-belt-beltbox", "iron-gear-wheel", "express-gearbox", 0.133)
            rm.ReplaceIngredientProportional("express-transport-belt-loader", "iron-gear-wheel", "express-gearbox", 0.1)
            rm.ReplaceIngredientProportional("turbo-transport-belt-loader", "tungsten-plate", "spurving-bearing", 0.2)
            if mods["BrimStuffMk2"] then
                rm.ReplaceIngredientProportional("turbo-transport-belt-beltbox", "tungsten-plate", "spurving-bearing", 0.2)
            else
                rm.ReplaceIngredientProportional("turbo-transport-belt-beltbox", "iron-gear-wheel", "spurving-bearing", 0.2)
            end
        end
    end

    if misc.difficulty == 3 then
        rm.ReplaceIngredientProportional("fast-transport-belt-beltbox", "iron-plate", "malleable-logarithmic-casing", 0.25)
    else
        rm.ReplaceIngredientProportional("fast-transport-belt-beltbox", "iron-plate", "galvanized-steel-plate", 0.2)
    end

    if misc.difficulty > 1 then
        if mods["ThemTharHillsMk2"] or mods["BrimStuffMk2"] or (mods["LasingAroundMk2"] and mods["space-age"]) or not mods["space-age"] then
            rm.RemoveIngredient("express-transport-belt-beltbox", "iron-plate", 99999)
        else
            rm.ReplaceIngredientProportional("express-transport-belt-beltbox", "iron-plate", "hardened-hull", 0.133)
        end
    else
        rm.ReplaceIngredientProportional("fast-transport-belt-beltbox", "iron-plate", "galvanized-steel-plate", 0.2)
    end
end

if mods["scrap-industry"] then
    if mods["space-age"] then
        tm.AddUnlock("foundry", "molten-zinc-from-scrap")
        tm.AddUnlock("foundry", "brass-liquation")
    end

    if data.raw.item["mech-scrap"] then
        if misc.difficulty > 1 then
            rm.AddIngredient("sort-mech-scrap", "mech-scrap", 4)
            rm.AddProduct("sort-mech-scrap", {type="item", name="linkages", amount=1, independent_probability=0.5})
        else
            rm.AddIngredient("sort-mech-scrap", "mech-scrap", 3)
        end
        rm.AddProduct("sort-mech-scrap", {type="item", name="brass-plate", amount=1, independent_probability=0.5})
        rm.AddProduct("sort-mech-scrap", {type="item", name="brass-scrap", amount_min=1, amount_max=3})
        data.raw.recipe["sort-mech-scrap"].energy_required = 4

        ScrapIndustry.items["linkages"] = {scrap="mech-scrap", scale=ScrapIndustry.CHEAP, failrate=0.02}
        ScrapIndustry.items["complex-joint"] = {scrap={"mech-scrap"}, scale=ScrapIndustry.RARE, failrate=0.03}
        ScrapIndustry.items["fast-gearbox"] = {scrap="mech-scrap", scale=ScrapIndustry.RARE, failrate=0.02}
        ScrapIndustry.items["express-gearbox"] = {scrap={"mech-scrap"}, scale=ScrapIndustry.RARE, failrate=0.03}
        ScrapIndustry.items["gyro"] = {scrap={"mech-scrap", "circuit-scrap", "zinc-scrap"}, scale=ScrapIndustry.RARE, failrate=0.03}
    else
        ScrapIndustry.items["linkages"] = {scrap={"brass-scrap", "iron-scrap"}, scale=ScrapIndustry.CHEAP, failrate=0.02}
        ScrapIndustry.items["complex-joint"] = {scrap={"brass-scrap", "iron-scrap"}, scale=ScrapIndustry.RARE, failrate=0.03}
        ScrapIndustry.items["fast-gearbox"] = {scrap={"brass-scrap", "iron-scrap", "zinc-scrap"}, scale=ScrapIndustry.RARE, failrate=0.02}
        ScrapIndustry.items["express-gearbox"] = {scrap={"brass-scrap", "iron-scrap", "zinc-scrap"}, scale=ScrapIndustry.RARE, failrate=0.03}
        ScrapIndustry.items["gyro"] = {scrap={"brass-scrap", "circuit-scrap", "zinc-scrap"}, scale=ScrapIndustry.RARE, failrate=0.03}

        ScrapIndustry.items["iron-gear-wheel"] = {scrap={"brass-scrap", "iron-scrap"}, scale=ScrapIndustry.COMMON, failrate=0.02}
    end

    if data.raw.item["plastic-bits"] then
        table.insert(ScrapIndustry.items["complex-joint"].scrap, "plastic-bits")
    end
    if rm.GetIngredientCount("express-gearbox", "titanium-plate") > 0 then
        table.insert(ScrapIndustry.items["express-gearbox"].scrap, "titanium-scrap")
    end

    ScrapIndustry.recipes["brass-precursor"] = {ignore=true}
    ScrapIndustry.items["zinc-plate"] = {scrap="zinc-scrap", scale=ScrapIndustry.COMMON, failrate=0.01, recycle=2}
    ScrapIndustry.items["brass-plate"] = {scrap="brass-scrap", scale=ScrapIndustry.COMMON, failrate=0.01, recycle=2}

    ScrapIndustry.items["pipe"] = {scrap={"brass-scrap", "iron-scrap"}, scale=ScrapIndustry.CHEAP, failrate=0.01}
    ScrapIndustry.items["brass-balls"] = {scrap="brass-scrap", scale=ScrapIndustry.CHEAP, failrate=0.01}
    ScrapIndustry.items["bearing"] = {scrap="brass-scrap", scale=ScrapIndustry.UNCOMMON, failrate=0.03}
    ScrapIndustry.items["pipe-flange"] = {scrap="brass-scrap", scale=ScrapIndustry.CHEAP, failrate=0.01}
    ScrapIndustry.items["flywheel"] = {scrap="zinc-scrap", scale=ScrapIndustry.CHEAP, failrate=0.02}
    ScrapIndustry.items["battery"] = {scrap={"zinc-scrap", "copper-scrap"}, scale=ScrapIndustry.CHEAP, failrate=0.02}

    ScrapIndustry.items["galvanized-steel-plate"] = {scrap="steel-scrap", scale=ScrapIndustry.UNCOMMON, failrate=0.01}
    ScrapIndustry.items["galvanized-rod"] = {scrap={"iron-scrap", "zinc-scrap"}, scale=ScrapIndustry.COMMON, failrate=0.02}
    ScrapIndustry.items["galvanized-panel"] = {scrap="iron-scrap", scale=ScrapIndustry.COMMON, failrate=0.01}
    ScrapIndustry.items["galvanized-tubing"] = {scrap="iron-scrap", scale=ScrapIndustry.COMMON, failrate=0.02}
    ScrapIndustry.items["malleable-logarithmic-casing"] = {scrap={"iron-scrap", "zinc-scrap"}, scale=ScrapIndustry.CHEAP, failrate=0.02}
    ScrapIndustry.items["loadbearing-lattice"] = {scrap={"steel-scrap", "zinc-scrap"}, scale=ScrapIndustry.UNCOMMON, failrate=0.02}
    ScrapIndustry.items["hardened-hull"] = {scrap={"steel-scrap", "brass-scrap"}, scale=ScrapIndustry.UNCOMMON, failrate=0.02}
    ScrapIndustry.items["spurving-bearing"] = {scrap={"brass-scrap", "tungsten-scrap"}, scale=ScrapIndustry.RARE, failrate=0.02}

    ScrapIndustry.recipes["casting-pipe-flange"] = {ignore=true}
    ScrapIndustry.recipes["casting-pipe"] = {ignore=true}
    ScrapIndustry.recipes["casting-iron-gear-wheel"] = {ignore=true}
    ScrapIndustry.recipes["casting-flywheel"] = {ignore=true}

    if settings.startup["scrap-industry-no-mercy"].value then
    else
        if misc.difficulty > 1 then
            ScrapIndustry.recipes["pipe-flange"] = {ignore=true}
            ScrapIndustry.recipes["pipe"].ignore = nil
        end
        ScrapIndustry.recipes["brass-balls"] = {ignore=true}
    end
end

if mods["pf-beacon-rework"] then
    rm.ReplaceIngredientProportional("breaker-box", "steel-plate", "galvanized-steel-plate")
end

if mods["AdequateAlternatives"] then
    if mods["space-age"] and misc.difficulty < 3 then
        rm.RemoveIngredient("copper-magazine", "copper-plate", 1) -- this is a boon in space platform energy (brass smelting is faster) at minor complexity cost
    end
    rm.AddIngredient("copper-magazine", "brass-plate", 1)
    rm.ReplaceIngredientProportional("difference-engine", "copper-plate", "brass-plate", 1)
    data.raw.recipe["difference-engine"].icons[2].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/iron-gear-wheel.png")

    data.raw.recipe["mechanical-module"].icons[2].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/iron-gear-wheel.png")

    data.raw.recipe["steampunk-gear"].icons[1].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/iron-gear-wheel.png")

    data.raw.recipe["oil-cut-gear"].icons[1].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/iron-gear-wheel.png")
    rm.MultiplyRecipe("oil-cut-gear", 2)
    rm.ReplaceIngredientProportional("oil-cut-gear", "steel-plate", "brass-plate", mods["space-age"] and 4 or 5, 1)

    rm.AddIngredient("asteroid-uranium-sorting", "brass-asteroid-chunk", 1)

    rm.AddIngredient("supermotor", "bearing", 1)

    rm.ReplaceIngredientProportional("precision-multiregulator", "iron-gear-wheel", "linkages")

    if mods["IfNickelMk2"] then
        if misc.difficulty == 1 then
            data.raw.recipe["ferrous-wheel"].icons[1].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics",
                "icons/iron-gear-wheel.png")
            data.raw.recipe["ferrous-wheel"].energy_required = 1.5
            rm.AddIngredient("ferrous-wheel", "brass-plate", 2)
            rm.AddProduct("ferrous-wheel", "iron-gear-wheel", 1)
        end
    end

    if misc.difficulty > 1 then
        if not mods["BrimStuffMk2"] then
            if mods["space-age"] or not mods["LunarLandings"] then
                rm.AddIngredient("grenade-rocket-propellant", "pipe-flange", 1)
            end
        end

        rm.ReplaceIngredientProportional("linkage-inserter", "iron-stick", "linkages", 0.5, 2)
        data.raw.recipe["linkage-inserter"].icons[2].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/linkages.png")

        rm.ReplaceIngredientProportional("long-linkage-inserter", "iron-stick", "linkages", 0.5, 2)
        data.raw.recipe["long-linkage-inserter"].icons[2].icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics",
            "icons/linkages.png")
        rm.ReplaceIngredientProportional("stirling-engine", "iron-stick", "linkages", 1)
        rm.ReplaceIngredientProportional("stirling-engine", "iron-gear-wheel", "flywheel", mods["BrimStuffMk2"] and 1 or 0.5)
    end

    if misc.difficulty == 3 then
        if mods["IfNickelMk2"] then
            rm.AddIngredient("hand-assembler", "galvanized-tubing", 4)
        end

        rm.ReplaceIngredientProportional("yumako-battery", "iron-stick", "galvanized-rod")

        if not mods["IfNickelMk2"] then
            rm.AddIngredient("module-casing", "galvanized-panel", 2)

            rm.AddIngredient("coke-module", "plastic-bar", 3)
            rm.AddIngredient("hippie-module", "copper-plate", 3)
            rm.AddIngredient("mechanical-module", "brass-plate", 3)
            rm.AddIngredient("quantity-module", "malleable-logarithmic-casing", 1)
        end

        rm.AddIngredient("scientific-logistic-robot", "logistic-science-pack", 2)
        rm.AddIngredient("scientific-construction-robot", "automation-science-pack", 2)
    else
        rm.AddIngredient("scientific-logistic-robot", "logistic-science-pack", 1)
        rm.AddIngredient("scientific-construction-robot", "automation-science-pack", 1)
    end

    if mods["IfNickelMk2"] then
        if misc.difficulty == 3 then
            rm.ReplaceIngredientProportional("precision-arm", "iron-gear-wheel", "linkages", 1)
        else
            rm.ReplaceIngredientProportional("precision-arm", "iron-stick", "linkages", 0.5)
        end

        if misc.difficulty > 1 then
            rm.RemoveIngredient("quadcopter-robot-frame", "advanced-circuit", 99999)
            rm.AddIngredient("quadcopter-robot-frame", "gyro", 1)

            if not data.raw.item["tracker"] then
                rm.RemoveIngredient("frying-robot-flame", "electronic-circuit", 99999)
                rm.AddIngredient("frying-robot-flame", "gyro", 2)
            end
        end
    end

    if misc.difficulty == 3 and not mods["IfNickelMk2"] then
        rm.AddProduct("actual-automation-science", "automation-science-pack", 2)
        data.raw.recipe["actual-automation-science"].energy_required = data.raw.recipe["actual-automation-science"].energy_required + 10
    end

    if misc.difficulty == 3 and mods["ThemTharHillsMk2"] then
        rm.AddIngredient("calibrated-motor", "malleable-logarithmic-casing", 2)
    end

    if misc.difficulty == 3 then
        rm.AddProduct("bot-sacrifice", "repair-pack", 2)
    elseif misc.difficulty == 2 then
        rm.AddProduct("bot-sacrifice", "repair-pack", 1)
    end

end
