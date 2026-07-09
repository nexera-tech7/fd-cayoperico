local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = "^5[^3 TStudio Entity Set Loader^5]"
L1_1 = Config
if not L1_1 then
  L1_1 = {}
  Config = L1_1
end
L1_1 = Config
L2_1 = Config
L2_1 = L2_1.EntitySets
if not L2_1 then
  L2_1 = {}
end
L1_1.EntitySets = L2_1
L1_1 = LoadResourceFile
L2_1 = GetCurrentResourceName
L2_1 = L2_1()
L3_1 = "entitysets/_manifest.lua"
L1_1 = L1_1(L2_1, L3_1)
if not L1_1 then
  L2_1 = print
  L3_1 = L0_1
  L4_1 = " ^1\226\157\140 Could not load entitysets/_manifest.lua^7"
  L3_1 = L3_1 .. L4_1
  L2_1(L3_1)
  return
end
L2_1 = load
L3_1 = L1_1
L2_1, L3_1 = L2_1(L3_1)
if not L2_1 then
  L4_1 = print
  L5_1 = string
  L5_1 = L5_1.format
  L6_1 = "%s ^1\226\157\140 Error loading manifest: %s^7"
  L7_1 = L0_1
  L8_1 = tostring
  L9_1 = L3_1
  L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L8_1(L9_1)
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
  return
end
L4_1 = pcall
L5_1 = L2_1
L4_1, L5_1 = L4_1(L5_1)
if not L4_1 or not L5_1 then
  L6_1 = print
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "%s ^1\226\157\140 Error executing manifest: %s^7"
  L9_1 = L0_1
  L10_1 = tostring
  L11_1 = L5_1
  L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L10_1(L11_1)
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
  return
end
L6_1 = 0
L7_1 = ipairs
L8_1 = L5_1
L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
  L13_1 = "entitysets/"
  L14_1 = L12_1
  L15_1 = ".lua"
  L13_1 = L13_1 .. L14_1 .. L15_1
  L14_1 = LoadResourceFile
  L15_1 = GetCurrentResourceName
  L15_1 = L15_1()
  L16_1 = L13_1
  L14_1 = L14_1(L15_1, L16_1)
  if L14_1 then
    L15_1 = load
    L16_1 = L14_1
    L15_1, L16_1 = L15_1(L16_1)
    if L15_1 then
      L17_1 = pcall
      L18_1 = L15_1
      L17_1, L18_1 = L17_1(L18_1)
      if L17_1 then
        L19_1 = type
        L20_1 = L18_1
        L19_1 = L19_1(L20_1)
        if "table" == L19_1 then
          L19_1 = ipairs
          L20_1 = L18_1
          L19_1, L20_1, L21_1, L22_1 = L19_1(L20_1)
          for L23_1, L24_1 in L19_1, L20_1, L21_1, L22_1 do
            L25_1 = Config
            L25_1 = L25_1.EntitySets
            L26_1 = Config
            L26_1 = L26_1.EntitySets
            L26_1 = #L26_1
            L26_1 = L26_1 + 1
            L25_1[L26_1] = L24_1
            L6_1 = L6_1 + 1
          end
          L19_1 = TStudioUtils
          L19_1 = L19_1.Debug
          L20_1 = string
          L20_1 = L20_1.format
          L21_1 = "%s ^2Loaded %s^7 (%d entries)"
          L22_1 = L0_1
          L23_1 = L12_1
          L24_1 = #L18_1
          L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L20_1(L21_1, L22_1, L23_1, L24_1)
          L19_1(L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
      end
      else
        L19_1 = print
        L20_1 = string
        L20_1 = L20_1.format
        L21_1 = "%s ^1\226\157\140 Error executing %s: %s^7"
        L22_1 = L0_1
        L23_1 = L13_1
        L24_1 = tostring
        L25_1 = L18_1
        L24_1, L25_1, L26_1 = L24_1(L25_1)
        L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L20_1(L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
        L19_1(L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
      end
    else
      L17_1 = print
      L18_1 = string
      L18_1 = L18_1.format
      L19_1 = "%s ^1\226\157\140 Error loading %s: %s^7"
      L20_1 = L0_1
      L21_1 = L13_1
      L22_1 = tostring
      L23_1 = L16_1
      L22_1, L23_1, L24_1, L25_1, L26_1 = L22_1(L23_1)
      L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
      L17_1(L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
    end
  else
    L15_1 = TStudioUtils
    L15_1 = L15_1.Debug
    L16_1 = string
    L16_1 = L16_1.format
    L17_1 = "%s ^3\226\154\160 File not found: %s^7"
    L18_1 = L0_1
    L19_1 = L13_1
    L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L16_1(L17_1, L18_1, L19_1)
    L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
  end
end
L7_1 = print
L8_1 = string
L8_1 = L8_1.format
L9_1 = "%s ^2\226\156\133 Loaded %d entity set(s) from %d file(s)^7"
L10_1 = L0_1
L11_1 = L6_1
L12_1 = #L5_1
L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L8_1(L9_1, L10_1, L11_1, L12_1)
L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
