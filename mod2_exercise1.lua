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

function table.tostring(t, maxDepth, indent)
  if type(t) ~= "table" then
    if type(t) == "string" then
      return '"' .. t .. '"'
    end
    return tostring(t)
  end

  if maxDepth < 0 then
    return '"' .. tostring(t) .. '"'
  end

  local stringTable = "{\n"

  local subIndent = indent .. "  "

  for key, value in pairs(t) do
    stringTable = stringTable .. indent

    if type(key) ~= "number" then
      if type(key) == "string" and string.find(key, " ") then
        stringTable = stringTable .. '["' .. key .. '"]' .. " = "
      else
        stringTable = stringTable .. key .. " = "
      end
    end

    if key == "parent" then
      value = tostring(value)
    end
    local subTableString = table.tostring(value, maxDepth - 1, subIndent)

    stringTable = stringTable .. subTableString .. ",\n"
  end
    local fixIndent = string.sub(indent, 1, #indent - 2)
    stringTable = stringTable .. fixIndent .. "}"

    return stringTable
end

function main()
  local rootElement = setupRootElement()
  print(table.tostring(rootElement, 3, '  '))
end

main()
