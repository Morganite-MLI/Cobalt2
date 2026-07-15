-- Additional recipes if Space Exploration mod is enabled
local util = require("data-util")

if mods["space-exploration"] then
  se_delivery_cannon_recipes["cobaltite-ore"] = {name= "cobaltite-ore"}
  se_delivery_cannon_recipes["cobalt-plate"] = {name= "cobalt-plate"}
  util.se_landfill({ore="cobaltite-ore"})

  util.se_matter({ore="cobaltite-ore", energy_required=1, quant_out=10, stream_out=600})
  data:extend({
  {
    type = "item-subgroup",
    name = "cobalt",
    group = "resources",
    order = "a-h-z-a",
  }
  })
  util.set_item_subgroup("cobalt-plate", "cobalt")
  data:extend({
  {
    type = "item",
    name = "cobalt-ingot",
    icons = {{icon = "__Cobalt2__/graphics/icons/cobalt-ingot.png", icon_size = 64}},
    order = "b-b",
    stack_size = 50,
    subgroup = "cobalt",
  },
  {
    type = "fluid",
    name = "molten-cobalt",
    default_temperature = 232,
    max_temperature = 232,
    base_color = {r=191, g=219, b=233},
    flow_color = {r=191, g=219, b=233},
    icons = {{icon = "__Cobalt2__/graphics/icons/molten-cobalt.png", icon_size = 64}},
    order = "a[molten]-a",
    pressure_to_speed_ratio = 0.4,
    flow_to_energy_ratio = 0.59,
    auto_barrel = false,
    subgroup = "fluid",
  },
  {
    type = "recipe",
    categories = {"smelting"},
    name = "molten-cobalt",
    subgroup = "cobalt",
    results = {
      {type = "fluid", name = "molten-cobalt", amount = mods["Krastorio2"] and 750 or 900},
    },
    energy_required = 45,
    ingredients = {
      {type = "item", name = mods["Krastorio2"] and "enriched-cobalt" or "cobaltite-ore", amount = 24},
      {type = "fluid", name = "se-pyroflux", amount = 10},
    },
    enabled = false,
    always_show_made_in = true,
    allow_as_intermediate = false,
    order = "a-a"
  },
  {
    type = "recipe",
    name = "cobalt-ingot",
    categories = {"casting"},
    results = {{type="item", name="cobalt-ingot", amount=1}},
    energy_required = 18.75,
    ingredients = {
      {type = "fluid", name = "molten-cobalt", amount = 250},
    },
    enabled = false,
    always_show_made_in = true,
    allow_as_intermediate = false,
  },
  {
    type = "recipe",
    categories = {"crafting"},
    name = "cobalt-ingot-to-plate",

    icons = {
      {icon = "__Cobalt2__/graphics/icons/cobalt-plate.png", icon_size = 64},
      {icon = "__Cobalt2__/graphics/icons/cobalt-ingot.png", icon_size = 32, scale = 0.125, shift = {-8, -8}},
    },
    results = {
      {type="item", name = "cobalt-plate", amount = 10},
    },
    energy_required = 3.75,
    ingredients = {
      {type="item", name = "cobalt-ingot", amount = 1}
    },
    enabled = false,
    always_show_made_in = true,
    allow_decomposition = false,
    order = "a-c-b"
  },
  })
  util.add_effect("se-pyroflux-smelting", {type = "unlock-recipe", recipe= "molten-cobalt"})
  util.add_effect("se-pyroflux-smelting", {type = "unlock-recipe", recipe= "cobalt-ingot"})
  util.add_effect("se-pyroflux-smelting", {type = "unlock-recipe", recipe= "cobalt-ingot-to-plate"})
  util.add_effect("se-vulcanite-smelting", {type = "unlock-recipe", recipe= "molten-cobalt"})
  util.add_effect("se-vulcanite-smelting", {type = "unlock-recipe", recipe= "cobalt-ingot"})
  util.add_effect("se-vulcanite-smelting", {type = "unlock-recipe", recipe= "cobalt-ingot-to-plate"})
  if mods["Krastorio2"] then
    util.set_item_subgroup("enriched-cobalt", "cobalt")
    data.raw.recipe["enriched-cobalt-plate"].order= "d[cobalt-plate]"
    se_delivery_cannon_recipes["enriched-cobalt"] = {name= "enriched-cobalt"}
  end
  se_delivery_cannon_recipes["cobalt-ingot"] = {name= "cobalt-ingot"}

end