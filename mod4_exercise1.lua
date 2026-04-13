function quickSort(list, firstHalf, finalHalf)
  if firstHalf < finalHalf then
    local p = divide(list, firstHalf, finalHalf)

    quickSort(list, firstHalf, p - 1)
    quickSort(list, p + 1, finalHalf)
  end
end

function quickSortMiddlePivot(list, firstHalf, finalHalf)
  if firstHalf < finalHalf then
    local p = math.floor((firstHalf + finalHalf)/2)

    quickSort(list, firstHalf, p - 1)
    quickSort(list, p + 1, finalHalf)
  end
end

function divide(list, firstHalf, finalHalf)
  local pivot = list[finalHalf]
  local i = firstHalf - 1

  for j = firstHalf, finalHalf - 1 do
    if list[j] < pivot then
      i = i + 1
      list[i], list[j] = list[j], list[i]
    end
  end

  if pivot < list[i + 1] then
    list[i + 1], list[finalHalf] = list[finalHalf], list[i + 1]
  end

  return i + 1
end

function listNlogn(size)
  local list = {}

  for i = 1, size do
    list[i] = math.random(1, 10000)
  end
  return list
end

function listNSquared(size)
  local list = {}
  for i = 1, size do
    list[i] = i
  end
  return list
end

function main()
  math.randomseed(os.time())

  local n = 10000
  --Verify O(N log N) Execution Time
  local t1 = os.clock()

  local list1 = listNlogn(n)
  quickSort(list1, 1, n)

  local t2 = os.clock()
  local executionTimeNlogn = (t2 - t1) * 1000
  print("O(N log N) Execution Time: " .. executionTimeNlogn)

  --Verify O(N^2) Execution Time
  local t3 = os.clock()

  local list2 = listNSquared(n)
  quickSort(list2, 1, n)

  local t4 = os.clock()
  local executionTimeNSquared = (t4 - t3) * 1000
  print("O(N^2) Execution Time: " .. executionTimeNSquared)

  --Verify O(N^2) fix
  local t5 = os.clock()

  local list3 = listNSquared(n)
  quickSortMiddlePivot(list3, 1, n)

  local t6 = os.clock()
  local executionFixNSquared = (t6 - t5) * 1000
  print("Fix O(N^2) Execution Time: " .. executionFixNSquared)
end

main()
