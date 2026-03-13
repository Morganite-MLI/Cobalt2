local util = require("__bzlib__/data-util")

local cobaltCarbidePre = {"chemical-science-pack"}
local cobaltCarbideIng = {
  { "automation-science-pack", 1 },
  { "logistic-science-pack", 1 },
  { "chemical-science-pack", 1 }
}
local cobaltElecPre = {"chemical-science-pack"}
local cobaltElecIng = {
  { "automation-science-pack", 1 },
  { "logistic-science-pack", 1 },
  { "chemical-science-pack", 1 }
}

if mods["space-exploration"] then
  cobaltCarbidePre = {"space-science-pack"}
  cobaltCarbideIng = {
    { "automation-science-pack", 1 },
    { "logistic-science-pack", 1 },
    { "chemical-science-pack", 1 },
    { "se-rocket-science-pack", 1 },
    { "space-science-pack", 1 }
  }
  cobaltElecPre = {"space-science-pack"}
  cobaltElecIng = {
    { "automation-science-pack", 1 },
    { "logistic-science-pack", 1 },
    { "chemical-science-pack", 1 },
    { "se-rocket-science-pack", 1 },
    { "space-science-pack", 1 }
  }
end

data:extend({
      {
        type = "technology",
        name = "cobalt-refining",
        icons = {{ icon = "__Cobalt2__/graphics/icons/cobalt-plate.png", icon_size = 64 }},
        prerequisites = {"advanced-material-processing"},
        effects = {
            {
              type = "unlock-recipe",
              recipe = "cobalt-plate",
            }
        },
        unit =
        {
          count = 75,
          ingredients =
          {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 }
          },
          time = 30
        }
    },
    {
      type = "technology",
      name = "cobalt-carbide",
      icons = {{ icon = "__Cobalt2__/graphics/icons/cobalt-carbide.png", icon_size = 64 }},
      prerequisites = cobaltCarbidePre,
      effects = {
          {
            type = "unlock-recipe",
            recipe = "cobalt-carbide",
          }
      },
      unit =
      {
        count = 100,
        ingredients = cobaltCarbideIng,
        time = 30
      }
  },
  {
    type = "technology",
    name = "cobalt-electromagnet",
    icons = {{ icon = "__Cobalt2__/graphics/icons/cobalt-electromagnet.png", icon_size = 128 }},
    prerequisites = cobaltElecPre,
    effects = {
        {
          type = "unlock-recipe",
          recipe = "cobalt-electromagnet",
        }
    },
    unit =
    {
      count = 100,
      ingredients = cobaltElecIng,
      time = 30
    }
}
})
if mods["space-exploration"] then
  data:extend({
  {
    type = "technology",
    name = "cobalt-substrates",
    icons = {
      { icon = "__space-exploration-graphics__/graphics/technology/data-card.png", icon_size = 141},
      { icon = "__Cobalt2__/graphics/icons/cobalt-plate.png", icon_size = 64, scale=0.5, shift= {-16, -16}},
    },
    prerequisites = {"production-science-pack"},
    effects = {
        {
          type = "unlock-recipe",
          recipe = "cobalt-data-storage-substrate",
        }
    },
    unit =
    {
      count = 75,
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack", 1 },
        { "chemical-science-pack", 1 },
        { "se-rocket-science-pack", 1 },
        { "space-science-pack", 1 },
        { "production-science-pack", 1 }
      },
      time = 30
    }
}
})
end