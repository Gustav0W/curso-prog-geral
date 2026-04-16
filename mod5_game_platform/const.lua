local const = {
  games = {
    {
      name = 'Sudoku',
      filename = 'sudoku',
    },
    {
      name = 'Minesweeper',
        filename = 'minesweeper',
        difficulties = {
          easy =   { rows = 9,  cols = 9,  mines = 10 },
          medium = { rows = 16, cols = 16, mines = 40 },
          hard =   { rows = 30, cols = 30, mines = 99 },
        }
    }
  }
}

return const
