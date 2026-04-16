local Board = require("board")
local Config = require("const")

local Minesweeper = {}

function Minesweeper.create()
  local ms = {}

  print("--- CAMPO MINADO ---")
  print("1 - Facil")
  print("2 - Medio")
  print("3 - Dificil")
  io.write("Qual dificuldade deseja: ")
  local answer = io.read()

  local difficultyId = {
    ["1"] = "easy",
    ["2"] = "medium",
    ["3"] = "hard",
  }

  local key = difficultyId[answer] or "easy"
  local gameMinesweeper

  for _, game in pairs(Config.games) do
    if game.name == "Minesweeper" then
      gameMinesweeper = game
    end
  end

  local config = gameMinesweeper.difficulties[key]

  ms.rows = config.rows
  ms.cols = config.cols
  ms.minesCount = config.mines

  ms.totalCells = ms.rows * ms.cols
  ms.cellsToWin = ms.totalCells - ms.minesCount
  ms.openedCells = 0

  ms.flagsPlaced = 0
  ms.starTime = nil
  ms.totalMines = ms.minesCount

  ms.board = Board.create(ms.rows, ms.cols, "-")

  setmetatable(ms, { __index = Minesweeper})
  return ms
end

function Minesweeper:isValid(row, column)
  if row >= 1 and row <= self.rows and column >= 1 and column <= self.cols then
    return true
  end
  return false
end

function Minesweeper:plantMines(firstRow, firstCol)
  self.mines = {}
  for i = 1, self.rows do
    self.mines[i] = {}
  end

  local planted = 0
  math.randomseed(os.time())

  while planted < self.minesCount do
    local plantRow = math.random(1, self.rows)
    local plantColumn = math.random(1, self.cols)

    local isFirstPlay = (plantRow >= firstRow - 1 and plantRow <= firstRow + 1) and
                      (plantColumn >= firstCol - 1 and plantColumn <= firstCol + 1)

    if not self.mines[plantRow][plantColumn] and not isFirstPlay then
      self.mines[plantRow][plantColumn] = true
      planted = planted + 1
    end
  end
end

function Minesweeper:countAround(row, column)
  local count = 0

  for i = row - 1, row + 1 do
    for j = column - 1, column + 1 do
      local isSelf = (i == row and j == column)
      if not isSelf and self:isValid(i, j) and self.mines[i][j] then
        count = count + 1
      end
    end
  end

  return count
end

function Minesweeper:playerRound(row, col)
  if not self:isValid(row, col) then
    return true
  end

  if self.board.data[row][col] ~= "-" then
    return true
  end

  if self.mines[row][col] then
    print("CABUUUUUMMMM INSANE EXPLOSIONS")
    return false
  end

  local neighborBombCount = self:countAround(row, col)
  self.board.data[row][col] = tostring(neighborBombCount)

  self.openedCells = self.openedCells + 1

  if neighborBombCount == 0 then
    for i = row - 1, row + 1 do
      for j = col - 1, col + 1 do
        self:playerRound(i, j)
      end
    end
  end

  return true
end

function Minesweeper:toggleFlag(row, col)
  if not self:isValid(row, col) then
    return true
  end

  local current = self.board.data[row][col]

  if current == "-" then
    self.board.data[row][col] = "F"
    self.flagsPlaced = self.flagsPlaced + 1
  elseif current == "F" then
    self.board.data[row][col] = "-"
    self.flagsPlaced = self.flagsPlaced - 1
  end
end

function Minesweeper:run()
  self.startTime = os.time()
  local isFirstMove = true
  local keepPlaying = true

  while keepPlaying do
    local timer = 0
    if not isFirstMove then
        timer = os.time() - self.startTime
    end

    local remainingMines = self.minesCount - self.flagsPlaced
    print("Bombas: " .. remainingMines)
    print("Flags: " .. self.flagsPlaced)
    print("Timer: " .. timer .. "s")

    self.board:draw()

    if self.openedCells == self.cellsToWin then
      print("Congratulations! You won!")
      break
    end

    local action = ""
    while action ~= "O" and action ~= "F" do
      print("O - Open cell | F - Put/Remove a flag")
      io.write("Type an action: ")
      action = io.read():upper()

      if action ~= "O" and action ~= "F" then
        print("Invalid action, try O or F")
      end
    end

    io.write("Type the row: ")
    local rowInput = io.read()
    local row = tonumber(rowInput)

    io.write("Type the column: ")
    local colInput = io.read()
    local col = tonumber(colInput)

    if row and col then
      if not self:isValid(row, col) then
        print ("Invalid coordinates! Please choose a row/column within the board limits.")

      elseif action == "O" then
        if isFirstMove then
          self:plantMines(row, col)
          isFirstMove = false
        end

        if self.board.data[row][col] == "F" then
          print("You can't open a cell with a flag! Remove it first")

        elseif self.board.data[row][col] ~= "-" then
          print("You've already played in this space!")

        elseif not self:playerRound(row, col) then
          self.board:draw()
          print("You lost!")
          keepPlaying = false
        end

      elseif action == "F" then
        local isAlreadyFlag = (self.board.data[row][col] == "F")

        if self.flagsPlaced < self.minesCount or isAlreadyFlag then
          self:toggleFlag(row, col)
        else
          print("You can't put more flags than the number of mines planted")
          io.read()
        end
      end
    else
      print("Invalid Coordinates")
    end
  end
end

return Minesweeper
