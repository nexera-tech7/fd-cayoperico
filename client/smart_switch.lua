local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = GetResourceState
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = "started" == L1_2 or "starting" == L1_2
  return L2_2
end
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = GetEntityCoords
  L1_2 = PlayerPedId
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L1_2 = nil
  L2_2 = 25.0
  L3_2 = ipairs
  L4_2 = Config
  L4_2 = L4_2.EntitySets
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2.floorManaged
    if L9_2 then
      L9_2 = L8_2.ipl
      if L9_2 then
        L9_2 = L8_2.coords
        if L9_2 then
          L9_2 = L0_2.x
          L10_2 = L8_2.coords
          L10_2 = L10_2.x
          L9_2 = L9_2 - L10_2
          L10_2 = L0_2.y
          L11_2 = L8_2.coords
          L11_2 = L11_2.y
          L10_2 = L10_2 - L11_2
          L11_2 = L0_2.z
          L12_2 = L8_2.coords
          L12_2 = L12_2.z
          L11_2 = L11_2 - L12_2
          L12_2 = L9_2 * L9_2
          L13_2 = L10_2 * L10_2
          L12_2 = L12_2 + L13_2
          L13_2 = L11_2 * L11_2
          L12_2 = L12_2 + L13_2
          if L2_2 > L12_2 then
            L2_2 = L12_2
            L1_2 = L8_2.ipl
          end
        end
      end
    end
  end
  return L1_2
end
function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = ipairs
  L5_2 = Config
  L5_2 = L5_2.EntitySets
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.ipl
    if L10_2 == A0_2 then
      L10_2 = L9_2.coords
      if L10_2 then
        L10_2 = IsIplActive
        L11_2 = A0_2
        L10_2 = L10_2(L11_2)
        if not L10_2 then
          return
        end
        L10_2 = GetInteriorAtCoords
        L11_2 = L9_2.coords
        L11_2 = L11_2.x
        L12_2 = L9_2.coords
        L12_2 = L12_2.y
        L13_2 = L9_2.coords
        L13_2 = L13_2.z
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = IsValidInterior
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if not L11_2 or 0 == L10_2 then
          return
        end
        L11_2 = A1_2[A2_2]
        if not L11_2 then
          return
        end
        if A3_2 then
          L12_2 = ActivateInteriorEntitySet
          L13_2 = L10_2
          L14_2 = L11_2.open
          L12_2(L13_2, L14_2)
          L12_2 = DeactivateInteriorEntitySet
          L13_2 = L10_2
          L14_2 = L11_2.closed
          L12_2(L13_2, L14_2)
        else
          L12_2 = ActivateInteriorEntitySet
          L13_2 = L10_2
          L14_2 = L11_2.closed
          L12_2(L13_2, L14_2)
          L12_2 = DeactivateInteriorEntitySet
          L13_2 = L10_2
          L14_2 = L11_2.open
          L12_2(L13_2, L14_2)
        end
        L12_2 = RefreshInterior
        L13_2 = L10_2
        L12_2(L13_2)
        return
      end
    end
  end
end
L3_1 = pairs
L4_1 = Config
L4_1 = L4_1.SmartSwitches
if not L4_1 then
  L4_1 = {}
end
L3_1, L4_1, L5_1, L6_1 = L3_1(L4_1)
for L7_1, L8_1 in L3_1, L4_1, L5_1, L6_1 do
  L9_1 = L0_1
  L10_1 = L8_1.resourceName
  L9_1 = L9_1(L10_1)
  if not L9_1 then
    L9_1 = TStudioUtils
    L9_1 = L9_1.Debug
    L10_1 = "^3[TStudio Smart Switch]^7 Skipping '%s' (resource '%s' not running)"
    L11_1 = L10_1
    L10_1 = L10_1.format
    L12_1 = L7_1
    L13_1 = L8_1.resourceName
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1 = L10_1(L11_1, L12_1, L13_1)
    L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
  else
    L9_1 = TStudioUtils
    L9_1 = L9_1.Debug
    L10_1 = "^2[TStudio Smart Switch]^7 Initializing '%s'"
    L11_1 = L10_1
    L10_1 = L10_1.format
    L12_1 = L7_1
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1 = L10_1(L11_1, L12_1)
    L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
    L9_1 = L8_1.locales
    if L9_1 then
      L9_1 = L8_1.locales
      L10_1 = Config
      if L10_1 then
        L10_1 = Config
        L10_1 = L10_1.Locale
        if L10_1 then
          goto lbl_47
        end
      end
      L10_1 = "en"
      ::lbl_47::
      L9_1 = L9_1[L10_1]
    end
    if not L9_1 then
      L10_1 = TStudioUtils
      L10_1 = L10_1.Debug
      L11_1 = "^1[TStudio Smart Switch]^7 No locale found for '%s', skipping"
      L12_1 = L11_1
      L11_1 = L11_1.format
      L13_1 = L7_1
      L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1 = L11_1(L12_1, L13_1)
      L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
    else
      L10_1 = {}
      L11_1 = ipairs
      L12_1 = L8_1.props
      L11_1, L12_1, L13_1, L14_1 = L11_1(L12_1)
      for L15_1, L16_1 in L11_1, L12_1, L13_1, L14_1 do
        L17_1 = GetHashKey
        L18_1 = L16_1
        L17_1 = L17_1(L18_1)
        L18_1 = RequestModel
        L19_1 = L17_1
        L18_1(L19_1)
        L18_1 = table
        L18_1 = L18_1.insert
        L19_1 = L10_1
        L20_1 = L17_1
        L18_1(L19_1, L20_1)
      end
      L11_1 = L8_1.outlineColor
      if not L11_1 then
        L11_1 = {}
      end
      L12_1 = L11_1.r
      if not L12_1 then
        L12_1 = 128
      end
      L13_1 = L11_1.g
      if not L13_1 then
        L13_1 = 64
      end
      L14_1 = L11_1.b
      if not L14_1 then
        L14_1 = 0
      end
      L15_1 = nil
      L16_1 = L8_1.header
      if L16_1 then
        L16_1 = L8_1.header
        L16_1 = L16_1.topColor
        if L16_1 then
          L16_1 = L8_1.header
          L16_1 = L16_1.bottomColor
          if L16_1 then
            L16_1 = {}
            L17_1 = L8_1.header
            L17_1 = L17_1.topColor
            L16_1.topColor = L17_1
            L17_1 = L8_1.header
            L17_1 = L17_1.bottomColor
            L16_1.bottomColor = L17_1
            L15_1 = L16_1
          end
        end
      end
      function L16_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
        L0_2 = PlayerPedId
        L0_2 = L0_2()
        L1_2 = GetInteriorFromEntity
        L2_2 = L0_2
        L1_2 = L1_2(L2_2)
        if 0 == L1_2 then
          L2_2 = nil
          return L2_2
        end
        L2_2 = GetRoomKeyFromEntity
        L3_2 = L0_2
        L2_2 = L2_2(L3_2)
        L3_2 = GetInteriorRoomIndexByHash
        L4_2 = L1_2
        L5_2 = L2_2
        L3_2 = L3_2(L4_2, L5_2)
        if -1 == L3_2 then
          L4_2 = nil
          return L4_2
        end
        L4_2 = GetInteriorRoomName
        L5_2 = L1_2
        L6_2 = L3_2
        return L4_2(L5_2, L6_2)
      end
      function L17_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
        if not A0_2 then
          L1_2 = nil
          return L1_2
        end
        L1_2 = string
        L1_2 = L1_2.lower
        L2_2 = A0_2
        L1_2 = L1_2(L2_2)
        L2_2 = pairs
        L3_2 = L8_1.roomBlinds
        L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
        for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
          L8_2 = string
          L8_2 = L8_2.find
          L9_2 = L1_2
          L10_2 = L6_2
          L11_2 = 1
          L12_2 = true
          L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
          if L8_2 then
            L8_2 = L7_2
            L9_2 = L6_2
            return L8_2, L9_2
          end
        end
        L2_2 = nil
        return L2_2
      end
      L18_1 = nil
      function L19_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
        L2_2 = PlayerPedId
        L2_2 = L2_2()
        L3_2 = GetInteriorFromEntity
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if 0 == L3_2 then
          return
        end
        if A1_2 then
          L4_2 = ActivateInteriorEntitySet
          L5_2 = L3_2
          L6_2 = A0_2.open
          L4_2(L5_2, L6_2)
          L4_2 = DeactivateInteriorEntitySet
          L5_2 = L3_2
          L6_2 = A0_2.closed
          L4_2(L5_2, L6_2)
        else
          L4_2 = ActivateInteriorEntitySet
          L5_2 = L3_2
          L6_2 = A0_2.closed
          L4_2(L5_2, L6_2)
          L4_2 = DeactivateInteriorEntitySet
          L5_2 = L3_2
          L6_2 = A0_2.open
          L4_2(L5_2, L6_2)
        end
        L4_2 = RefreshInterior
        L5_2 = L3_2
        L4_2(L5_2)
        L4_2 = L1_1
        L4_2 = L4_2()
        if L4_2 then
          L5_2 = L18_1
          if L5_2 then
            L5_2 = TriggerServerEvent
            L6_2 = "tstudio_zmapdata:blindToggle"
            L7_2 = L4_2
            L8_2 = L18_1
            L9_2 = A1_2
            L5_2(L6_2, L7_2, L8_2, L9_2)
          end
        end
        L5_2 = TStudioUtils
        L5_2 = L5_2.Debug
        L6_2 = "^2[TStudio Smart Switch]^7 Toggled blinds: %s \226\134\146 %s (ipl: %s, room: %s)"
        L7_2 = L6_2
        L6_2 = L6_2.format
        if A1_2 then
          L8_2 = A0_2.open
          if L8_2 then
            goto lbl_54
          end
        end
        L8_2 = A0_2.closed
        ::lbl_54::
        if A1_2 then
          L9_2 = "open"
          if L9_2 then
            goto lbl_60
          end
        end
        L9_2 = "closed"
        ::lbl_60::
        L10_2 = L4_2 or L10_2
        if not L4_2 then
          L10_2 = "unknown"
        end
        L11_2 = L18_1
        if not L11_2 then
          L11_2 = "unknown"
        end
        L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      end
      L20_1 = RegisterNetEvent
      L21_1 = "tstudio_zmapdata:blindSync"
      L20_1(L21_1)
      L20_1 = AddEventHandler
      L21_1 = "tstudio_zmapdata:blindSync"
      function L22_1(A0_2, A1_2, A2_2, A3_2)
        local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
        L4_2 = GetPlayerServerId
        L5_2 = PlayerId
        L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2()
        L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
        if A3_2 == L4_2 then
          return
        end
        L4_2 = L2_1
        L5_2 = A0_2
        L6_2 = L8_1.roomBlinds
        L7_2 = A1_2
        L8_2 = A2_2
        L4_2(L5_2, L6_2, L7_2, L8_2)
        L4_2 = TStudioUtils
        L4_2 = L4_2.Debug
        L5_2 = "^2[TStudio Smart Switch]^7 Remote blind sync: %s %s \226\134\146 %s"
        L6_2 = L5_2
        L5_2 = L5_2.format
        L7_2 = A0_2
        L8_2 = A1_2
        if A2_2 then
          L9_2 = "open"
          if L9_2 then
            goto lbl_26
          end
        end
        L9_2 = "closed"
        ::lbl_26::
        L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      end
      L20_1(L21_1, L22_1)
      L20_1 = nil
      L21_1 = Config
      L21_1 = L21_1.MenuUI
      if L21_1 then
        L21_1 = Config
        L21_1 = L21_1.MenuUI
        L21_1 = L21_1.smartSwitches
        if L21_1 then
          goto lbl_139
        end
      end
      L21_1 = {}
      ::lbl_139::
      L22_1 = ProximityMenu
      L23_1 = L22_1
      L22_1 = L22_1.Create
      L24_1 = {}
      L25_1 = L9_1["menu-title"]
      L24_1.title = L25_1
      L25_1 = L9_1["menu-description"]
      L24_1.subtitle = L25_1
      L24_1.headerGradient = L15_1
      L24_1.menuType = "smartSwitches"
      L25_1 = L21_1.position
      L24_1.position = L25_1
      L25_1 = L21_1.size
      L24_1.size = L25_1
      L25_1 = {}
      L26_1 = {}
      L26_1.id = "open"
      L27_1 = L9_1["open-blinds"]
      L26_1.label = L27_1
      L27_1 = L9_1["open-blinds"]
      L26_1.description = L27_1
      L27_1 = {}
      L27_1.id = "close"
      L28_1 = L9_1["close-blinds"]
      L27_1.label = L28_1
      L28_1 = L9_1["close-blinds"]
      L27_1.description = L28_1
      L25_1[1] = L26_1
      L25_1[2] = L27_1
      L24_1.items = L25_1
      L22_1 = L22_1(L23_1, L24_1)
      L24_1 = L22_1
      L23_1 = L22_1.On
      L25_1 = "open"
      function L26_1()
        local L0_2, L1_2, L2_2
        L0_2 = L20_1
        if L0_2 then
          L0_2 = L19_1
          L1_2 = L20_1
          L2_2 = true
          L0_2(L1_2, L2_2)
        end
      end
      L23_1(L24_1, L25_1, L26_1)
      L24_1 = L22_1
      L23_1 = L22_1.On
      L25_1 = "close"
      function L26_1()
        local L0_2, L1_2, L2_2
        L0_2 = L20_1
        if L0_2 then
          L0_2 = L19_1
          L1_2 = L20_1
          L2_2 = false
          L0_2(L1_2, L2_2)
        end
      end
      L23_1(L24_1, L25_1, L26_1)
      L23_1 = 0
      L24_1 = math
      L24_1 = L24_1.huge
      L25_1 = Citizen
      L25_1 = L25_1.CreateThread
      function L26_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
        L0_2 = L8_1.interactionRange
        if not L0_2 then
          L0_2 = 1.5
        end
        L1_2 = L8_1.center
        L2_2 = 1.5
        while true do
          L3_2 = ZoneUtils
          if L3_2 then
            L3_2 = ZoneUtils
            L3_2 = L3_2.GetCachedPlayerPosition
            L3_2 = L3_2()
            if L3_2 then
              goto lbl_19
            end
          end
          L3_2 = GetEntityCoords
          L4_2 = PlayerPedId
          L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L4_2()
          L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
          ::lbl_19::
          L4_2 = L3_2.x
          L5_2 = L1_2.x
          L4_2 = L4_2 - L5_2
          L5_2 = L3_2.y
          L6_2 = L1_2.y
          L5_2 = L5_2 - L6_2
          L6_2 = L4_2 * L4_2
          L7_2 = L5_2 * L5_2
          L6_2 = L6_2 + L7_2
          L7_2 = 40000
          if L6_2 > L7_2 then
            L7_2 = 0
            L23_1 = L7_2
            L7_2 = math
            L7_2 = L7_2.huge
            L24_1 = L7_2
            L7_2 = Wait
            L8_2 = 5000
            L7_2(L8_2)
          else
            L7_2 = 2500
            if L6_2 > L7_2 then
              L7_2 = 0
              L23_1 = L7_2
              L7_2 = math
              L7_2 = L7_2.huge
              L24_1 = L7_2
              L7_2 = Wait
              L8_2 = 2000
              L7_2(L8_2)
            else
              L7_2 = 0
              L8_2 = math
              L8_2 = L8_2.huge
              L9_2 = ipairs
              L10_2 = L10_1
              L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
              for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
                L15_2 = GetClosestObjectOfType
                L16_2 = L3_2.x
                L17_2 = L3_2.y
                L18_2 = L3_2.z
                L19_2 = L2_2
                L20_2 = L14_2
                L21_2 = false
                L22_2 = false
                L23_2 = false
                L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
                if 0 ~= L15_2 then
                  L16_2 = GetEntityCoords
                  L17_2 = L15_2
                  L16_2 = L16_2(L17_2)
                  L17_2 = L3_2.x
                  L18_2 = L16_2.x
                  L17_2 = L17_2 - L18_2
                  L18_2 = L3_2.y
                  L19_2 = L16_2.y
                  L18_2 = L18_2 - L19_2
                  L19_2 = L3_2.z
                  L20_2 = L16_2.z
                  L19_2 = L19_2 - L20_2
                  L20_2 = L17_2 * L17_2
                  L21_2 = L18_2 * L18_2
                  L20_2 = L20_2 + L21_2
                  L21_2 = L19_2 * L19_2
                  L20_2 = L20_2 + L21_2
                  if L8_2 > L20_2 then
                    L8_2 = L20_2
                    L7_2 = L15_2
                  end
                end
              end
              L23_1 = L7_2
              L24_1 = L8_2
              L9_2 = Wait
              if 0 ~= L7_2 then
                L10_2 = L0_2 * L0_2
                if L8_2 <= L10_2 then
                  L10_2 = 250
                  if L10_2 then
                    goto lbl_121
                  end
                end
              end
              L10_2 = 500
              ::lbl_121::
              L9_2(L10_2)
            end
          end
        end
      end
      L25_1(L26_1)
      L25_1 = Citizen
      L25_1 = L25_1.CreateThread
      function L26_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
        L0_2 = false
        L1_2 = L8_1.interactionRange
        if not L1_2 then
          L1_2 = 1.5
        end
        L2_2 = L1_2 * L1_2
        L3_2 = 0
        while true do
          L4_2 = L23_1
          if 0 ~= L4_2 then
            L4_2 = L24_1
            if L2_2 >= L4_2 then
              L4_2 = ProximityMenu
              L5_2 = L4_2
              L4_2 = L4_2.IsOpen
              L4_2 = L4_2(L5_2)
              if not L4_2 then
                L4_2 = L23_1
                if L3_2 ~= L4_2 then
                  if 0 ~= L3_2 then
                    L4_2 = DoesEntityExist
                    L5_2 = L3_2
                    L4_2 = L4_2(L5_2)
                    if L4_2 then
                      L4_2 = SetEntityDrawOutline
                      L5_2 = L3_2
                      L6_2 = false
                      L4_2(L5_2, L6_2)
                    end
                  end
                  L3_2 = L23_1
                  L4_2 = SetEntityDrawOutlineColor
                  L5_2 = L12_1
                  L6_2 = L13_1
                  L7_2 = L14_1
                  L8_2 = 255
                  L4_2(L5_2, L6_2, L7_2, L8_2)
                  L4_2 = SetEntityDrawOutlineShader
                  L5_2 = 1
                  L4_2(L5_2)
                  L4_2 = SetEntityDrawOutline
                  L5_2 = L3_2
                  L6_2 = true
                  L4_2(L5_2, L6_2)
                end
                if not L0_2 then
                  L4_2 = AddTextEntry
                  L5_2 = "HelpSmartSwitch"
                  L6_2 = L9_1["help-notify"]
                  L4_2(L5_2, L6_2)
                  L0_2 = true
                end
                L4_2 = Config
                if L4_2 then
                  L4_2 = Config
                  L4_2 = L4_2.CustomHelpNotify
                  if L4_2 then
                    L4_2 = type
                    L5_2 = Config
                    L5_2 = L5_2.CustomHelpNotify
                    L4_2 = L4_2(L5_2)
                    if "function" == L4_2 then
                      L4_2 = Config
                      L4_2 = L4_2.CustomHelpNotify
                      L5_2 = L9_1["help-notify"]
                      L4_2(L5_2)
                  end
                end
                else
                  L4_2 = DisplayHelpTextThisFrame
                  L5_2 = "HelpSmartSwitch"
                  L6_2 = false
                  L4_2(L5_2, L6_2)
                end
                L4_2 = IsControlJustReleased
                L5_2 = 0
                L6_2 = 38
                L4_2 = L4_2(L5_2, L6_2)
                if L4_2 then
                  L4_2 = L16_1
                  L4_2 = L4_2()
                  L5_2 = L17_1
                  L6_2 = L4_2
                  L5_2, L6_2 = L5_2(L6_2)
                  if L5_2 then
                    L20_1 = L5_2
                    L18_1 = L6_2
                    L7_2 = L22_1
                    L8_2 = L7_2
                    L7_2 = L7_2.Open
                    L7_2(L8_2)
                    L7_2 = TStudioUtils
                    L7_2 = L7_2.Debug
                    L8_2 = "^2[TStudio Smart Switch]^7 Opened menu for room: %s"
                    L9_2 = L8_2
                    L8_2 = L8_2.format
                    L10_2 = L4_2 or L10_2
                    if not L4_2 then
                      L10_2 = "unknown"
                    end
                    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
                    L7_2(L8_2, L9_2, L10_2)
                  else
                    L7_2 = TStudioUtils
                    L7_2 = L7_2.Debug
                    L8_2 = "^3[TStudio Smart Switch]^7 No blinds for room: %s"
                    L9_2 = L8_2
                    L8_2 = L8_2.format
                    L10_2 = L4_2 or L10_2
                    if not L4_2 then
                      L10_2 = "unknown"
                    end
                    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
                    L7_2(L8_2, L9_2, L10_2)
                  end
                end
                L4_2 = Wait
                L5_2 = 0
                L4_2(L5_2)
            end
          end
          else
            if 0 ~= L3_2 then
              L4_2 = DoesEntityExist
              L5_2 = L3_2
              L4_2 = L4_2(L5_2)
              if L4_2 then
                L4_2 = SetEntityDrawOutline
                L5_2 = L3_2
                L6_2 = false
                L4_2(L5_2, L6_2)
              end
            end
            L3_2 = 0
            L0_2 = false
            L4_2 = Wait
            L5_2 = 500
            L4_2(L5_2)
          end
        end
      end
      L25_1(L26_1)
    end
  end
end
