local Board = {}

function Board.create(rows, columns, defaultValue)
  local board = {}
  board.rows = rows
  board.columns = columns
  board.data = {}

  for i=1,rows do
    board.data[i] = {}
    for j=1,columns do
      board.data[i][j] = defaultValue
    end
  end

  setmetatable(board, {
    __index = Board
  })
  return board
end

function Board:draw()
  local lines = {}

  local header = "    "
  for j = 1, self.columns do
    header = header .. j .. "  "
  end
  table.insert(lines, header)

  for i = 1, self.rows do
    local lineText = i .. " | "

    for j = 1, self.columns do
      local field = self.data[i][j]
      lineText = lineText .. field .. "  "
    end

    table.insert(lines, lineText)
  end

  local finalResult = table.concat(lines, "\n")
  print(finalResult)
end

return Board
