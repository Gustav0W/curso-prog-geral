function setupRootElement()
  local root = {}
  root.id = 'rootElement'
  root.visible = true
  root.color = 'red'
  root['background color'] = 'yellow'
  root.text = 'Main Window'
  root.children = {
    { id = 'child1', zOrder = 1, visible = true, parent = root },
    { id = 'child2', zOrder = 2, visible = true, parent = root },
    { id = 'child3', zOrder = 3, visible = false, clickVolume = 0.02, parent = root },
  }
  root.savedIndexes = { 4, 1, 3, 2, 5, total = 5 }
  root.layoutPositions = { 'top', 'left', 'bottom', 'right' }
  root.innerLengths = { x = 1, l = { x = 2, l = { x = 3, l = { x = 4, l = { x = 5, l = { x = 6 } } } } } }

  return root
end

local function isArray(t)
  local count = 0
  for index, _ in pairs(t) do
    count = count + 1
  end

  return count > 0 and count == #t
end

function table.tostring(t, maxDepth, indent, alreadySeen)
  alreadySeen = alreadySeen or {}

  if alreadySeen[t] then
    return string.format("%q", tostring(t))
  end
  alreadySeen[t] = true

  if type(t) ~= "table" then
    if type(t) == "string" then
      return string.format("%q", t)
    end
    return string.format("%q", tostring(t))
  end

  if maxDepth < 0 then
    return string.format("%q", tostring(t))
  end

  if type(t) == "table" then
    local isArray = isArray(t)
  end

  local stringTable = {}
  table.insert(stringTable, "{\n")

  local subIndent = indent .. "  "

  for key, value in pairs(t) do
    table.insert(stringTable, indent)

    if type(key) ~= "number" then
      if type(key) == "string" and string.find(key, " ") then
        table.insert(stringTable, string.format("[%q] = ", key))
      else
        table.insert(stringTable, string.format("%s = ", key))
      end
    end

    local subTableString = table.tostring(value, maxDepth - 1, subIndent, alreadySeen)
    table.insert(alreadySeen, value)

    table.insert(stringTable, subTableString .. ",\n")
  end

    local fixIndent = string.sub(indent, 1, #indent - 2)
    table.insert(stringTable, fixIndent .. "}")

    local result = table.concat(stringTable)

    return result
end

function main()
  local rootElement = setupRootElement()
  print(table.tostring(rootElement, 3, '  '))
end

main()
