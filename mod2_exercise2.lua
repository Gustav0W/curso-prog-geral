local craftRecipes = {
  {
    name = 'chair',
    ingredients = {
      { name = 'wood', count = 4 },
      { name = 'paint', count = 1 },
      { name = 'nail', count = 4 },
    },
  },
  {
    name = 'table',
    ingredients = {
      { name = 'wood', count = 8 },
      { name = 'paint', count = 1 },
      { name = 'nail', count = 4 },
    },
  },
  {
    name = 'halloween costume',
    ingredients = {
      { name = 'pumpkin', count = 1 },
      { name = 'cloth', count = 8 },
    },
  },
  {
    name = 'stone axe',
    ingredients = {
      { name = 'wood', count = 2 },
      { name = 'stone', count = 2 },
    },
  },
}

local craftsByIngredient = {}

function setupCraftsByIngredient()
  for _, recipe in ipairs(craftRecipes) do
    for _, ingredient in ipairs(recipe.ingredients) do

      if not craftsByIngredient[ingredient.name] then
        craftsByIngredient[ingredient.name] = {}
      end

      table.insert(craftsByIngredient[ingredient.name], recipe)
    end
  end
end

function getRecipes()
  return craftRecipes
end

function getRecipesByIngredientName(name)
  local recipes = craftsByIngredient[name]

  if not recipes then
    return {}
  end

  return recipes
end

function getAvailableRecipes(ingredients)
  local craftableRecipes = {}
  local alreadySeen = {}

  local inventory = {}

  for _, item in ipairs(ingredients) do
    inventory[item.name] = item.count
  end

  for _, inventoryItem in ipairs(ingredients) do
    local recipesToCheck = craftsByIngredient[inventoryItem.name] or {}

    for _, recipe in ipairs(recipesToCheck) do
      if not alreadySeen[recipe.name] then
        local canCraft = true

        for _, requirement in ipairs(recipe.ingredients) do
          local playerHas = inventory[requirement.name] or 0

          if playerHas < requirement.count then
            canCraft = false
            break
          end
        end

        if canCraft then
          table.insert(craftableRecipes, recipe)
          alreadySeen[recipe.name] = true
        end
      end
    end
  end
  --Tem muitos for aqui eu acho, provavelmente tem como reduzir essa quantidade...
  return craftableRecipes
end

function main()
  local showCraftsByIngredient = false
  local showGetAvailableRecipes = false
  local showGetRecipesByIngredientName = false

  setupCraftsByIngredient()

  local recipesFound = getRecipesByIngredientName("wood")
  local availableRecipes = getAvailableRecipes({
    { name = 'wood', count = 5 },
    { name = 'nail', count = 4 },
    { name = 'paint', count = 30 },
  })
if showGetRecipesByIngredientName then
    for _, recipe in ipairs(recipesFound) do
      print("Recipe: " .. tostring(recipe.name))

      for _, v in ipairs(recipe.ingredients) do
        print("Ingredient: " .. v.name .. " | Quantity: " .. v.count)
      end
    end
  end

  if showCraftsByIngredient then
    for ingredientName, recipesTable in pairs(craftsByIngredient) do
      io.write("Ingredient: " .. ingredientName .. "\n")
      for _, recipe in pairs(recipesTable) do
        print("Recipe: " .. recipe.name .. " | Ingredients: " .. tostring(recipe.ingredients))
      end
      print()
    end
  end

  if showGetAvailableRecipes then
      for _, recipe in ipairs(availableRecipes) do
        print("Recipe: " .. tostring(recipe.name))
        for _, v in ipairs(recipe.ingredients) do
          print("Ingredient: " .. v.name .. " | Quantity: " .. v.count)
        end
      end
    end
  end

main()
