local util = require("data-util")

data:extend({{
  type = "item-subgroup",
  name = "cobalt",
  group = "intermediate-products",
  order = "c"
}
})

local founding_category = "crafting"
if mods["bzfoundry2"] then
  founding_category = "founding"
end

local cobalt_carbide_ingredients = {{type="item", name="cobalt-plate", amount=6}}
if data.raw.item["tungsten-carbide"] then
  table.insert(cobalt_carbide_ingredients, {type="item", name="tungsten-carbide", amount=2})
end
if data.raw.item["tantalum-plate"] then
  table.insert(cobalt_carbide_ingredients,  {type="item", name="tantalum-plate", amount=3})
end

local high_power_cobalt_magnet_ingredients = {{type="item", name="cobalt-plate", amount=4}}
if data.raw.item["graphene"] then
  table.insert(high_power_cobalt_magnet_ingredients, {type="item", name="graphene", amount=2})
end
if data.raw.item["kr-rare-metals"] then
  table.insert(high_power_cobalt_magnet_ingredients, {type="item", name="kr-rare-metals", amount=2})
end

local cobalt_electromagnet_ingredients = {{type="item", name="cobalt-plate", amount=4}}
if data.raw.item["niobium-tin-cable"] then
  table.insert(cobalt_electromagnet_ingredients, {type="item", name="niobium-tin-cable", amount=2})
end
if data.raw.item["indium-solder"] then
  table.insert(cobalt_electromagnet_ingredients, {type="item", name="indium-solder", amount=1})
end

data:extend({
  {
    type = "item",
    name = "cobalt-plate",
    icon = "__Cobalt2__/graphics/icons/cobalt-plate.png",
    icon_size = 64,
    subgroup = "cobalt",
    order = "b[cobalt-plate]",
    stack_size = 100
  },
  {
    type = "item",
    name = "cobalt-carbide",
    icon = "__Cobalt2__/graphics/icons/cobalt-carbide.png",
    icon_size = 64,
    subgroup = "cobalt",
    order = "b[cobalt-carbide]",
    stack_size = 100,
  },
  {
    type = "item",
    name = "cobalt-electromagnet",
    icon = "__Cobalt2__/graphics/icons/cobalt-electromagnet.png",
    icon_size = 128,
    subgroup = "intermediate-product",
    order = "e[cobalt-electromagnet]",
    stack_size = 100,
  },
  {
    type = "item",
    name = "high-power-cobalt-magnet",
    icon = "__Cobalt2__/graphics/icons/high-power-cobalt-magnet.png",
    icon_size = 64,
    subgroup = "intermediate-product",
    order = "h[high-power-cobalt-magnet]",
    stack_size = 100,
  },
  {
    type = "recipe",
    name = "cobalt-plate",
    categories = {"smelting"},
    order = "a[cobalt-plate]",
    icons = (mods["Krastorio2"] and
        {
          { icon = "__Cobalt2__/graphics/icons/cobalt-plate.png", icon_size = 64},
          { icon = "__Cobalt2__/graphics/icons/cobaltite-ore.png", icon_size = 64, scale=0.125, shift= {-8, -8}},
        } or {
          { icon = "__Cobalt2__/graphics/icons/cobalt-plate.png", icon_size = 64},
        }),
    main_product = "cobalt-plate",
    enabled = false,
    energy_required = 24,
    ingredients = {{type="item", name="cobaltite-ore", amount=15}},
    results = {{type="item", name = "cobalt-plate", amount=5}}
  },
  {
    type = "recipe",
    name = "cobalt-carbide",
    categories = {founding_category},
    order = "d[cobalt-carbide]",
    enabled = false,
    energy_required = 4,
    ingredients = cobalt_carbide_ingredients,
    results = {{type="item", name="cobalt-carbide", amount=2}},
  },
  {
    type = "recipe",
    name = "high-power-cobalt-magnet",
    categories = {"crafting"},
    order = "h[high-power-cobalt-magnet]",
    enabled = false,
    energy_required = 5,
    ingredients = high_power_cobalt_magnet_ingredients,
    results = {{type="item", name="high-power-cobalt-magnet", amount=1}},
  },
  {
    type = "recipe",
    name = "cobalt-electromagnet",
    categories = {"crafting"},
    order = "c[cobalt-electromagnet]",
    enabled = false,
    energy_required = 4,
    ingredients = cobalt_electromagnet_ingredients,
    results = {{type="item", name="cobalt-electromagnet", amount=2}},
  }
})

if mods["space-exploration"] then
  util.add_unlock("se-space-assembling","high-power-cobalt-magnet")
else
  util.add_unlock("automation-3","high-power-cobalt-magnet")
end

if mods["Chromium2"] then
  data:extend({
    {
      type = "item",
      name = "co-cr-alloy",
      icon = "__Cobalt2__/graphics/icons/co-cr-alloy.png",
      icon_size = 64,
      subgroup = "cobalt",
      order = "c[cobalt-carbide]",
      stack_size = 100,
    },
    {
      type = "recipe",
      name = "co-cr-alloy",
      categories = {founding_category},
      order = "c[co-cr-alloy]",
      enabled = false,
      energy_required = 20,
      ingredients = {{type="item", name="cobalt-plate", amount=5}, {type="item", name="chromium-plate", amount=5}},
      results = {{type="item", name="co-cr-alloy", amount=10}},
    }
  })
  util.add_productivity("co-cr-alloy")
  util.add_unlock("robotics","co-cr-alloy")
end

if mods["space-exploration"] then
  data:extend({
    {
      type = "recipe",
      name = "cobalt-data-storage-substrate",
      icons = {
          { icon = "__space-exploration-graphics__/graphics/icons/data-storage-substrate.png", icon_size = 64},
          { icon = "__Cobalt2__/graphics/icons/cobalt-plate.png", icon_size = 64, scale=0.3},
        },
      categories = {"crafting"},
      group = "science",
      subgroup = "data-generic",
      order = "z-01",
      enabled = false,
      energy_required = 5,
      ingredients = {{type="item", name=mods["Krastorio2"] and "kr-glass" or "glass", amount=2},{type="item", name=mods["Krastorio2"] and "kr-silicon" or "silicon", amount=2},{type="item", name="cobalt-plate", amount=4}},
      results = {{type="item", name="se-data-storage-substrate", amount=1}, {type="item", name="se-scrap", amount=1, independent_probability=0.5}},
    }})
    if mods["Chromium2"] then
        data:extend({
        {
            type = "recipe",
            name = "co-cr-aeroframe-pole",
            icons = {
                { icon = "__space-exploration-graphics__/graphics/icons/aeroframe-pole.png", icon_size = 64},
                { icon = "__Cobalt2__/graphics/icons/co-cr-alloy.png", icon_size = 64, scale=0.3, shift= {-8, -8}},
            },
        categories = {"crafting"},
        group = "intermediate-products",
        subgroup = "specialist-assembling",
        order = "z-05",
        enabled = false,
        energy_required = 1,
        ingredients = {{type="item", name="se-beryllium-plate", amount=2},{type="item", name="co-cr-alloy", amount=2}},
        results = {{type="item", name="se-aeroframe-pole", amount=2}},
        }
        })
        util.add_unlock("se-aeroframe-pole","co-cr-aeroframe-pole")
        util.add_productivity("co-cr-aeroframe-pole")
    end
end


util.add_productivity("cobalt-plate")
util.add_productivity("cobalt-carbide")
util.add_productivity("high-power-cobalt-magnet")
util.add_productivity("cobalt-electromagnet")