local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = Citizen
L0_1 = L0_1.CreateThread
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = ipairs
  L1_2 = Config
  L1_2 = L1_2.Scenarios
  L1_2 = L1_2.Spheres
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = AddPopMultiplierSphere
    L7_2 = L5_2.coords
    L7_2 = L7_2.x
    L8_2 = L5_2.coords
    L8_2 = L8_2.y
    L9_2 = L5_2.coords
    L9_2 = L9_2.z
    L10_2 = L5_2.radius
    L11_2 = L5_2.pedMult
    L12_2 = L5_2.vehMult
    L13_2 = false
    L14_2 = false
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L0_2 = ipairs
  L1_2 = Config
  L1_2 = L1_2.Scenarios
  L1_2 = L1_2.PopAreas
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = AddPopMultiplierArea
    L7_2 = L5_2.pos1
    L7_2 = L7_2.x
    L8_2 = L5_2.pos1
    L8_2 = L8_2.y
    L9_2 = L5_2.pos1
    L9_2 = L9_2.z
    L10_2 = L5_2.pos2
    L10_2 = L10_2.x
    L11_2 = L5_2.pos2
    L11_2 = L11_2.y
    L12_2 = L5_2.pos2
    L12_2 = L12_2.z
    L13_2 = L5_2.pedMult
    L14_2 = L5_2.vehMult
    L15_2 = false
    L16_2 = false
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
end
L0_1(L1_1)
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not (A0_2 < 1) then
    L1_2 = Config
    L1_2 = L1_2.Scenarios
    L1_2 = L1_2.PopAreas
    L1_2 = #L1_2
    if not (A0_2 > L1_2) then
      goto lbl_20
    end
  end
  L1_2 = print
  L2_2 = "Invalid index. Please specify a valid area index (1-"
  L3_2 = Config
  L3_2 = L3_2.Scenarios
  L3_2 = L3_2.PopAreas
  L3_2 = #L3_2
  L4_2 = ")."
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2(L2_2)
  L1_2 = false
  do return L1_2 end
  ::lbl_20::
  L1_2 = Config
  L1_2 = L1_2.Scenarios
  L1_2 = L1_2.PopAreas
  L1_2 = L1_2[A0_2]
  L2_2 = DrawBox
  L3_2 = L1_2.pos1
  L3_2 = L3_2.x
  L4_2 = L1_2.pos1
  L4_2 = L4_2.y
  L5_2 = L1_2.pos1
  L5_2 = L5_2.z
  L6_2 = L1_2.pos2
  L6_2 = L6_2.x
  L7_2 = L1_2.pos2
  L7_2 = L7_2.y
  L8_2 = L1_2.pos2
  L8_2 = L8_2.z
  L9_2 = 0
  L10_2 = 255
  L11_2 = 0
  L12_2 = 100
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L2_2 = true
  return L2_2
end
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  if not (A0_2 < 1) then
    L1_2 = Config
    L1_2 = L1_2.Scenarios
    L1_2 = L1_2.Spheres
    L1_2 = #L1_2
    if not (A0_2 > L1_2) then
      goto lbl_20
    end
  end
  L1_2 = print
  L2_2 = "Invalid index. Please specify a valid sphere index (1-"
  L3_2 = Config
  L3_2 = L3_2.Scenarios
  L3_2 = L3_2.Spheres
  L3_2 = #L3_2
  L4_2 = ")."
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2(L2_2)
  L1_2 = false
  do return L1_2 end
  ::lbl_20::
  L1_2 = Config
  L1_2 = L1_2.Scenarios
  L1_2 = L1_2.Spheres
  L1_2 = L1_2[A0_2]
  L2_2 = DrawMarker
  L3_2 = 28
  L4_2 = L1_2.coords
  L4_2 = L4_2.x
  L5_2 = L1_2.coords
  L5_2 = L5_2.y
  L6_2 = L1_2.coords
  L6_2 = L6_2.z
  L7_2 = 0.0
  L8_2 = 0.0
  L9_2 = 0.0
  L10_2 = 0.0
  L11_2 = 0.0
  L12_2 = 0.0
  L13_2 = L1_2.radius
  L13_2 = L13_2 * 2
  L14_2 = L1_2.radius
  L14_2 = L14_2 * 2
  L15_2 = L1_2.radius
  L15_2 = L15_2 * 2
  L16_2 = 0
  L17_2 = 100
  L18_2 = 255
  L19_2 = 50
  L20_2 = false
  L21_2 = false
  L22_2 = 2
  L23_2 = false
  L24_2 = nil
  L25_2 = nil
  L26_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L2_2 = true
  return L2_2
end
L2_1 = Citizen
L2_1 = L2_1.CreateThread
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 0
    L0_2(L1_2)
    L0_2 = Config
    L0_2 = L0_2.Scenarios
    L0_2 = L0_2.DrawAreas
    if L0_2 then
      L0_2 = ipairs
      L1_2 = Config
      L1_2 = L1_2.Scenarios
      L1_2 = L1_2.PopAreas
      L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
      for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
        L6_2 = DrawBox
        L7_2 = L5_2.pos1
        L7_2 = L7_2.x
        L8_2 = L5_2.pos1
        L8_2 = L8_2.y
        L9_2 = L5_2.pos1
        L9_2 = L9_2.z
        L10_2 = L5_2.pos2
        L10_2 = L10_2.x
        L11_2 = L5_2.pos2
        L11_2 = L11_2.y
        L12_2 = L5_2.pos2
        L12_2 = L12_2.z
        L13_2 = 0
        L14_2 = 255
        L15_2 = 0
        L16_2 = 100
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      end
      L0_2 = ipairs
      L1_2 = Config
      L1_2 = L1_2.Scenarios
      L1_2 = L1_2.Spheres
      L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
      for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
        L6_2 = DrawMarker
        L7_2 = 28
        L8_2 = L5_2.coords
        L8_2 = L8_2.x
        L9_2 = L5_2.coords
        L9_2 = L9_2.y
        L10_2 = L5_2.coords
        L10_2 = L10_2.z
        L11_2 = 0.0
        L12_2 = 0.0
        L13_2 = 0.0
        L14_2 = 0.0
        L15_2 = 0.0
        L16_2 = 0.0
        L17_2 = L5_2.radius
        L17_2 = L17_2 * 2
        L18_2 = L5_2.radius
        L18_2 = L18_2 * 2
        L19_2 = L5_2.radius
        L19_2 = L19_2 * 2
        L20_2 = 0
        L21_2 = 100
        L22_2 = 255
        L23_2 = 50
        L24_2 = false
        L25_2 = false
        L26_2 = 2
        L27_2 = false
        L28_2 = nil
        L29_2 = nil
        L30_2 = false
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      end
    end
  end
end
L2_1(L3_1)
L2_1 = Config
L2_1 = L2_1.Debug
if L2_1 then
  L2_1 = RegisterCommand
  L3_1 = "drawnpcarea"
  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = tonumber
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = print
      L4_2 = "Usage: /drawnpcarea [index] - Draw rectangular NPC removal area"
      L3_2(L4_2)
      L3_2 = print
      L4_2 = "Total areas: "
      L5_2 = Config
      L5_2 = L5_2.Scenarios
      L5_2 = L5_2.PopAreas
      L5_2 = #L5_2
      L4_2 = L4_2 .. L5_2
      L3_2(L4_2)
      return
    end
    L3_2 = print
    L4_2 = "Drawing NPC removal area for index: "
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
        L0_3 = L0_1
        L1_3 = L2_2
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          break
        end
        L0_3 = IsControlJustPressed
        L1_3 = 0
        L2_3 = 200
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L0_3 = print
          L1_3 = "Stopped drawing NPC area."
          L0_3(L1_3)
          break
        end
      end
    end
    L3_2(L4_2)
  end
  L2_1(L3_1, L4_1)
  L2_1 = RegisterCommand
  L3_1 = "drawnpcsphere"
  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = tonumber
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = print
      L4_2 = "Usage: /drawnpcsphere [index] - Draw spherical NPC removal zone"
      L3_2(L4_2)
      L3_2 = print
      L4_2 = "Total spheres: "
      L5_2 = Config
      L5_2 = L5_2.Scenarios
      L5_2 = L5_2.Spheres
      L5_2 = #L5_2
      L4_2 = L4_2 .. L5_2
      L3_2(L4_2)
      return
    end
    L3_2 = print
    L4_2 = "Drawing NPC removal sphere for index: "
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
        L0_3 = L1_1
        L1_3 = L2_2
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          break
        end
        L0_3 = IsControlJustPressed
        L1_3 = 0
        L2_3 = 200
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L0_3 = print
          L1_3 = "Stopped drawing NPC sphere."
          L0_3(L1_3)
          break
        end
      end
    end
    L3_2(L4_2)
  end
  L2_1(L3_1, L4_1)
  L2_1 = RegisterCommand
  L3_1 = "drawnpcindex"
  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L2_2 = tonumber
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = print
      L4_2 = "Usage: /drawnpcindex [index]"
      L3_2(L4_2)
      L3_2 = print
      L4_2 = "Areas (1-"
      L5_2 = Config
      L5_2 = L5_2.Scenarios
      L5_2 = L5_2.PopAreas
      L5_2 = #L5_2
      L6_2 = "), Spheres ("
      L7_2 = Config
      L7_2 = L7_2.Scenarios
      L7_2 = L7_2.PopAreas
      L7_2 = #L7_2
      L7_2 = L7_2 + 1
      L8_2 = "-"
      L9_2 = Config
      L9_2 = L9_2.Scenarios
      L9_2 = L9_2.PopAreas
      L9_2 = #L9_2
      L10_2 = Config
      L10_2 = L10_2.Scenarios
      L10_2 = L10_2.Spheres
      L10_2 = #L10_2
      L9_2 = L9_2 + L10_2
      L10_2 = ")"
      L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
      L3_2(L4_2)
      return
    end
    L3_2 = Config
    L3_2 = L3_2.Scenarios
    L3_2 = L3_2.PopAreas
    L3_2 = #L3_2
    L3_2 = L2_2 <= L3_2
    L4_2 = L2_2 or L4_2
    if not L3_2 or not L2_2 then
      L4_2 = Config
      L4_2 = L4_2.Scenarios
      L4_2 = L4_2.PopAreas
      L4_2 = #L4_2
      L4_2 = L2_2 - L4_2
    end
    if L3_2 and L4_2 > 0 then
      L5_2 = Config
      L5_2 = L5_2.Scenarios
      L5_2 = L5_2.PopAreas
      L5_2 = #L5_2
      if L4_2 <= L5_2 then
        L5_2 = print
        L6_2 = "Drawing NPC removal area #"
        L7_2 = L4_2
        L6_2 = L6_2 .. L7_2
        L5_2(L6_2)
        L5_2 = Citizen
        L5_2 = L5_2.CreateThread
        function L6_2()
          local L0_3, L1_3, L2_3
          while true do
            L0_3 = Citizen
            L0_3 = L0_3.Wait
            L1_3 = 0
            L0_3(L1_3)
            L0_3 = L0_1
            L1_3 = L4_2
            L0_3(L1_3)
            L0_3 = IsControlJustPressed
            L1_3 = 0
            L2_3 = 200
            L0_3 = L0_3(L1_3, L2_3)
            if L0_3 then
              L0_3 = print
              L1_3 = "Stopped drawing."
              L0_3(L1_3)
              break
            end
          end
        end
        L5_2(L6_2)
    end
    else
      if not L3_2 and L4_2 > 0 then
        L5_2 = Config
        L5_2 = L5_2.Scenarios
        L5_2 = L5_2.Spheres
        L5_2 = #L5_2
        if L4_2 <= L5_2 then
          L5_2 = print
          L6_2 = "Drawing NPC removal sphere #"
          L7_2 = L4_2
          L6_2 = L6_2 .. L7_2
          L5_2(L6_2)
          L5_2 = Citizen
          L5_2 = L5_2.CreateThread
          function L6_2()
            local L0_3, L1_3, L2_3
            while true do
              L0_3 = Citizen
              L0_3 = L0_3.Wait
              L1_3 = 0
              L0_3(L1_3)
              L0_3 = L1_1
              L1_3 = L4_2
              L0_3(L1_3)
              L0_3 = IsControlJustPressed
              L1_3 = 0
              L2_3 = 200
              L0_3 = L0_3(L1_3, L2_3)
              if L0_3 then
                L0_3 = print
                L1_3 = "Stopped drawing."
                L0_3(L1_3)
                break
              end
            end
          end
          L5_2(L6_2)
      end
      else
        L5_2 = print
        L6_2 = "Invalid index. Total zones: "
        L7_2 = Config
        L7_2 = L7_2.Scenarios
        L7_2 = L7_2.PopAreas
        L7_2 = #L7_2
        L8_2 = Config
        L8_2 = L8_2.Scenarios
        L8_2 = L8_2.Spheres
        L8_2 = #L8_2
        L7_2 = L7_2 + L8_2
        L6_2 = L6_2 .. L7_2
        L5_2(L6_2)
      end
    end
  end
  L2_1(L3_1, L4_1)
  L2_1 = RegisterCommand
  L3_1 = "drawnpc"
  function L4_1()
    local L0_2, L1_2
    L0_2 = Config
    L0_2 = L0_2.Scenarios
    L1_2 = Config
    L1_2 = L1_2.Scenarios
    L1_2 = L1_2.DrawAreas
    L1_2 = not L1_2
    L0_2.DrawAreas = L1_2
    L0_2 = Config
    L0_2 = L0_2.Scenarios
    L0_2 = L0_2.DrawAreas
    if L0_2 then
      L0_2 = print
      L1_2 = "^2NPC removal areas visualization enabled. Press ESC or use /drawnpc again to disable.^0"
      L0_2(L1_2)
    else
      L0_2 = print
      L1_2 = "^1NPC removal areas visualization disabled.^0"
      L0_2(L1_2)
    end
  end
  L2_1(L3_1, L4_1)
end
