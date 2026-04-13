local sampleNames = { "Maria", "Lucia", "Arthur", "Boris", "Newton" }
local testN = 10000
local users = {}

function registerUser(name, skipSort)
  local lowerName = string.lower(name)
  table.insert(users, { id = #users, name = lowerName })

  if not skipSort then
    table.sort(users, function(a, b) return a.name < b.name end)
  end
end

function registerUsers(names)
  for _,name in ipairs(names) do
    registerUser(name, true)
  end

  table.sort(users, function(a, b) return a.name < b.name end)
end

function main()
  local names = {} -- 1
  local n = #sampleNames -- log N
  for i=1,testN do -- N
    names[i] = sampleNames[((i-1) % n)+1]  .. i -- 1
  end

  registerUser('Fulano') -- 1
  registerUsers(names) -- N + N log N
  registerUser('Beltrano') -- N log N

  print('Users registered: ', #users) -- log N
end
 -- O(N log N)
 -- Antes era O(N^2 log N)
 -- Talvez dê de melhorar, mas 40 segundos pra +-30ms por enquanto ta bom
local t1 = os.clock()
main()
local t2 = os.clock()
local executionTime = (t2 - t1) * 1000
print("Execution Time: " .. executionTime)
