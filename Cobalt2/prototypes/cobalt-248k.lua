local util = require("data-util")

if mods["248k-Redux"] then
data:extend({
    {
        type = "fluid",
        name = "fi-arc-pure-cobalt",
        default_temperature = 1900,
        max_temperature = 2650,
        heat_capacity = "100kJ",
        base_color = { r=0.92, g=0.29, b=0.22 },
        flow_color = { r=0.92, g=0.29, b=0.22 },
        pressure_to_speed_ratio = 0.400,
        flow_to_energy_ratio = 0,
        icon = "__Cobalt2__/graphics/icons/fi-arc-pure-cobalt.png",
        icon_size = 64, icon_mipmaps = 4,
        order = "a-a"
    },
    {
        type = "item",
        name = "fi-materials-pure-cobalt",
        icon = "__Cobalt2__/graphics/icons/fi-materials-pure-cobalt.png",
        icon_size = 64,
        stack_size = 100,
        subgroup = "fi_item_subgroup_a-c",
        order = "b-a",
    },
    {
        type = "recipe",
        name = "fi-purify-cobalt-recipe",
        enabled = false,
        categories = {"el_purifier_category"},
        main_product = "el_dirty_water",
        ingredients = {
            {type="fluid", name="water", amount=50},
            {type="item", name="cobaltite-ore", amount=10}
        },
        results = {
            {type="fluid", name="el_dirty_water", amount=50},
            {type="item", name="fi-materials-pure-cobalt", amount=5},
        },
        energy_required = 1,
        always_show_made_in = true,
        icon_size = 64,
        icons = (mods["Krastorio2"] and
        {
          { icon = "__248k-Redux-graphics__/ressources/fluids/el_dirty_water.png", icon_size = 64},
          { icon = "__Cobalt2__/graphics/icons/cobaltite-ore.png", icon_size = 64, scale=0.2, shift= {-8, -8}},
        } or {
          { icon = "__Cobalt2__/graphics/icons/cobaltite-ore.png", icon_size = 64},
        }),
        group = "fi_item_group",
        subgroup = "fi_item_subgroup_f",
        order = "f-a",
    },
    {
        type = "recipe",
        name = "fi-arc-pure-cobalt-recipe",
        enabled = false,
        categories = {"el_arc_furnace_category"},
        ingredients = {
            {type="item", name="fi-materials-pure-cobalt", amount=1},
        },
        results = {
            {type="fluid", name="fi-arc-pure-cobalt", amount=200},
        },
        energy_required = 0.2,
        order = "a-b",
        group = "fi_item_group",
        subgroup = "fi_item_subgroup_f",
        always_show_made_in = true
    },
    {
        type = "recipe",
        name = "fi-cast-pure-cobalt-recipe",
        enabled = false,
        categories = {"el_caster_category"},
        ingredients = {
            {type="fluid", name="fi-arc-pure-cobalt", amount=100},
        },
        results = {
            {type="item", name="cobalt-plate", amount=1},
        },
        energy_required = 0.2,
        order = "a-b",
        always_show_made_in = true,
        allow_decomposition = false
    }
})
util.add_unlock("fi_caster_tech","fi-arc-pure-cobalt-recipe")
util.add_unlock("fi_caster_tech","fi-cast-pure-cobalt-recipe")
util.add_unlock("fi_purifier_tech","fi-purify-cobalt-recipe")
end