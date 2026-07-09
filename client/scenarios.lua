local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = {}
L1_1 = false
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = Config
  L1_2 = L1_2.Debug
  if L1_2 then
    L1_2 = print
    L2_2 = A0_2
    L1_2(L2_2)
  end
end
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = ipairs
  L1_2 = Config
  L1_2 = L1_2.Scenarios
  L1_2 = L1_2.ScenarioAreas
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = AddScenarioBlockingArea
    L7_2 = L5_2.min
    L7_2 = L7_2.x
    L8_2 = L5_2.min
    L8_2 = L8_2.y
    L9_2 = L5_2.min
    L9_2 = L9_2.z
    L10_2 = L5_2.max
    L10_2 = L10_2.x
    L11_2 = L5_2.max
    L11_2 = L11_2.y
    L12_2 = L5_2.max
    L12_2 = L12_2.z
    L13_2 = true
    L14_2 = true
    L15_2 = true
    L16_2 = true
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L0_1
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = L2_1
    L8_2 = "Scenario blocking added for area: "
    L9_2 = L5_2.name
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
  end
end
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = ipairs
  L1_2 = L0_1
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = RemoveScenarioBlockingArea
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L0_2 = {}
  L0_1 = L0_2
  L0_2 = L2_1
  L1_2 = "Scenario blocking cleared."
  L0_2(L1_2)
end
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not (A0_2 < 1) then
    L1_2 = Config
    L1_2 = L1_2.Scenarios
    L1_2 = L1_2.ScenarioAreas
    L1_2 = #L1_2
    if not (A0_2 > L1_2) then
      goto lbl_13
    end
  end
  L1_2 = print
  L2_2 = "Invalid index. Please specify a valid area index."
  L1_2(L2_2)
  do return end
  ::lbl_13::
  L1_2 = Config
  L1_2 = L1_2.Scenarios
  L1_2 = L1_2.ScenarioAreas
  L1_2 = L1_2[A0_2]
  L2_2 = DrawBox
  L3_2 = L1_2.min
  L3_2 = L3_2.x
  L4_2 = L1_2.min
  L4_2 = L4_2.y
  L5_2 = L1_2.min
  L5_2 = L5_2.z
  L6_2 = L1_2.max
  L6_2 = L6_2.x
  L7_2 = L1_2.max
  L7_2 = L7_2.y
  L8_2 = L1_2.max
  L8_2 = L8_2.z
  L9_2 = 255
  L10_2 = 0
  L11_2 = 0
  L12_2 = 100
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end
L6_1 = Citizen
L6_1 = L6_1.CreateThread
function L7_1()
  local L0_2, L1_2
  L0_2 = L3_1
  L0_2()
end
L6_1(L7_1)
L6_1 = Citizen
L6_1 = L6_1.CreateThread
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 0
    L0_2(L1_2)
    L0_2 = L1_1
    if L0_2 then
      L0_2 = ipairs
      L1_2 = Config
      L1_2 = L1_2.Scenarios
      L1_2 = L1_2.ScenarioAreas
      L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
      for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
        L6_2 = DrawBox
        L7_2 = L5_2.min
        L7_2 = L7_2.x
        L8_2 = L5_2.min
        L8_2 = L8_2.y
        L9_2 = L5_2.min
        L9_2 = L9_2.z
        L10_2 = L5_2.max
        L10_2 = L10_2.x
        L11_2 = L5_2.max
        L11_2 = L11_2.y
        L12_2 = L5_2.max
        L12_2 = L12_2.z
        L13_2 = 255
        L14_2 = 0
        L15_2 = 0
        L16_2 = 100
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
end
L6_1(L7_1)
L6_1 = AddEventHandler
L7_1 = "onClientResourceStop"
function L8_1(A0_2)
  local L1_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if L1_2 == A0_2 then
    L1_2 = L4_1
    L1_2()
  end
end
L6_1(L7_1, L8_1)
L6_1 = Config
L6_1 = L6_1.Debug
if L6_1 then
  L6_1 = RegisterCommand
  L7_1 = "drawarea"
  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = tonumber
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = print
      L4_2 = "Usage: /drawarea [index]"
      L3_2(L4_2)
      return
    end
    L3_2 = print
    L4_2 = "Drawing area for index: "
    L5_2 = L2_2
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
    L3_2 = Citizen
    L3_2 = L3_2.CreateThread
    function L4_2()
      local L0_3, L1_3, L2_3
      while true do
        L0_3 = Citizen
        L0_3 = L0_3.Wait
        L1_3 = 0
        L0_3(L1_3)
        L0_3 = L5_1
        L1_3 = L2_2
        L0_3(L1_3)
        L0_3 = IsControlJustPressed
        L1_3 = 0
        L2_3 = 200
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L0_3 = print
          L1_3 = "Stopped drawing area."
          L0_3(L1_3)
          break
        end
      end
    end
    L3_2(L4_2)
  end
  L6_1(L7_1, L8_1)
  L6_1 = RegisterCommand
  L7_1 = "drawscenarios"
  function L8_1()
    local L0_2, L1_2
    L0_2 = L1_1
    L0_2 = not L0_2
    L1_1 = L0_2
    L0_2 = L1_1
    if L0_2 then
      L0_2 = print
      L1_2 = "^2Scenario areas visualization enabled. Use /drawscenarios again to disable.^0"
      L0_2(L1_2)
    else
      L0_2 = print
      L1_2 = "^1Scenario areas visualization disabled.^0"
      L0_2(L1_2)
    end
  end
  L6_1(L7_1, L8_1)
end
