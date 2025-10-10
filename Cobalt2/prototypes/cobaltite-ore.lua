local resource_autoplace = require('resource-autoplace');
local item_sounds = require('__base__.prototypes.item_sounds')

data.raw.planet.nauvis.map_gen_settings.autoplace_controls["cobaltite-ore"] = {}
data.raw.planet.nauvis.map_gen_settings.autoplace_settings.entity.settings["cobaltite-ore"] = {}
resource_autoplace.initialize_patch_set("cobaltite-ore", true)

data:extend({
  {
    type = "autoplace-control",
    category = "resource",
    name = "cobaltite-ore",
    richness = true,
    order = "b-e"
  },
  {
    type = "resource",
    icon_size = 64,
    icon_mipmaps = 3,
    name = "cobaltite-ore",
    icon = "__Cobalt2__/graphics/icons/cobaltite-ore.png",
    flags = { "placeable-neutral" },
    order = "a-b-a",
    map_color = { r = 0.20, g = 0.20, b = 1.00 },
    minable =
    {
      hardness = 1,
      mining_particle = "copper-ore-particle",
      mining_time = 1,
      result = "cobaltite-ore"
    },
    collision_box = { { -0.1, -0.1 }, { 0.1, 0.1 } },
    selection_box = { { -0.5, -0.5 }, { 0.5, 0.5 } },

    autoplace = resource_autoplace.resource_autoplace_settings {
      name = "cobaltite-ore",
      order = "b-z",
      base_density = 2,
      base_spots_per_km2 = 1,
      has_starting_area_placement = true,
      regular_rq_factor_multiplier = 1.0,
      starting_rq_factor_multiplier = 1.0,
    },

    stage_counts = { 15000, 9500, 5500, 2900, 1300, 400, 150, 80 },
    stages =
    {
      sheet =
      {
        filename = "__Cobalt2__/graphics/entity/ores/hr-cobaltite-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  },
  {
    type = "item",
    name = "cobaltite-ore",
    icon_size = 64,
    icon_mipmaps = 3,
    icon = "__Cobalt2__/graphics/icons/cobaltite-ore.png",
    subgroup = "raw-resource",
    order = "t-c-a",
    stack_size = 50,
    weight = 20 * kg,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move
  },
})
