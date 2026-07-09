



local function DebugLog(message)
  local debugFunc
  debugFunc = TStudioUtils
  if debugFunc then
    debugFunc = TStudioUtils
    debugFunc = debugFunc.Debug
    if debugFunc then
      debugFunc = TStudioUtils
      debugFunc = debugFunc.Debug
      debugFunc(message)
    end
  else
    debugFunc = Config
    if debugFunc then
      debugFunc = Config
      debugFunc = debugFunc.Debug
      if debugFunc then
        print(message)
      end
    end
  end
end

local function GetClosestFloor(playerZ, floorsTable)
  local closestFloorIndex, smallestDiff, iter, state, firstKey, floorIndex, floorData, absDiff

  closestFloorIndex = -1
  smallestDiff = math.huge

  for floorIndex, floorData in pairs(floorsTable) do
    absDiff = math.abs(playerZ - floorData.height)
    if smallestDiff > absDiff then
      smallestDiff = absDiff
      closestFloorIndex = floorIndex
    end
  end

  TStudioUtils.Debug(
    ("^3[TStudio IPL MANAGER]^7 Closest floor: %d, Difference: %.2f"):format(closestFloorIndex, smallestDiff)
  )

  return closestFloorIndex, smallestDiff
end

local function IsResourceRunning(resourceName)
  local startIndex, totalResources, step, i, foundResource

  startIndex = 0
  totalResources = GetNumResources()
  totalResources = totalResources - 1
  step = 1

  for i = startIndex, totalResources, step do
    foundResource = GetResourceByFindIndex(i)
    if foundResource == resourceName then
      return true
    end
  end

  return false
end

local function IsPlayerOnValidFloor(floorConfig)
  local playerCoords, floorIndex, floorData, floorHeight, heightDiff
  local ped

  ped = PlayerPedId()
  playerCoords = GetEntityCoords(ped)

  for floorIndex, floorData in pairs(floorConfig.floors) do
    floorHeight = floorData.height
    heightDiff = math.abs(playerCoords.z - floorHeight)
    if heightDiff <= 2.5 then
      return true
    end
  end

  return false
end

local function IsPlayerInAreaRadius(floorConfig, radius)
  local cachedPos, centerVec3, radiusSquared, distSquared
  local playerCoords, playerVec2, centerVec2, distVec, distance

  if ZoneUtils then
    cachedPos = ZoneUtils.GetCachedPlayerPosition()
    centerVec3 = vector3(floorConfig.center.x, floorConfig.center.y, floorConfig.center.z)
    radiusSquared = radius * radius
    distSquared = ZoneUtils.Distance2DSquared(cachedPos, centerVec3)

    if radiusSquared >= distSquared then
      TStudioUtils.Debug("^2[TStudio IPL MANAGER]^7 Player is within the radius of the area.")
      return true
    end
  else
    playerCoords = GetEntityCoords(PlayerPedId())
    playerVec2 = vector2(playerCoords.x, playerCoords.y)
    centerVec2 = vector2(floorConfig.center.x, floorConfig.center.y)
    distVec = playerVec2 - centerVec2
    distance = #distVec

    TStudioUtils.Debug(
      ("^3[TStudio IPL MANAGER]^7 Checking area: Center = (%.2f, %.2f), Player = (%.2f, %.2f), Distance = %.2f, Radius = %.2f")
      :format(centerVec2.x, centerVec2.y, playerVec2.x, playerVec2.y, distance, radius)
    )

    if radius >= distance then
      TStudioUtils.Debug("^2[TStudio IPL MANAGER]^7 Player is within the radius of the area.")
      return true
    end
  end

  TStudioUtils.Debug("^3[TStudio IPL MANAGER]^7 Player is not within the radius of the area.")
  return false
end

local function IsPlayerOnPillboxFloor()
  return IsPlayerOnValidFloor(Config.FloorConfigs.pillbox)
end

local function IsPlayerOnOpiumFloor()
  return IsPlayerOnValidFloor(Config.FloorConfigs.opium)
end

local function IsPlayerNearPillbox()
  return IsPlayerInAreaRadius(Config.FloorConfigs.pillbox, 100.0)
end

local function IsPlayerNearOpium()
  return IsPlayerInAreaRadius(Config.FloorConfigs.opium, 100.0)
end

local function ActivatePillboxEntitySet()
  local interiorId, isEntitySetActive

  TStudioUtils.Debug("^2[TStudio IPL MANAGER]^7 Activating entity set for floor")
  Citizen.Wait(500)

  interiorId = GetInteriorFromEntity(PlayerPedId())

  if interiorId ~= 0 then
    LoadInterior(interiorId)

    while true do
      if IsInteriorReady(interiorId) then
        break
      end
      Citizen.Wait(50)
    end

    isEntitySetActive = IsInteriorEntitySetActive(interiorId, "r7_privacy_off")
    if not isEntitySetActive then
      TStudioUtils.Debug("^2[TStudio IPL MANAGER]^7 Activating interior entity set: r7_privacy_off")
      ActivateInteriorEntitySet(interiorId, "r7_privacy_off")
      RefreshInterior(interiorId)
    end
  end
end

local function CheckAndActivatePillboxMD()
  TriggerServerEvent("checkResourceState", "tstudio_pillbox_md")

  RegisterNetEvent("receiveResourceState")
  AddEventHandler("receiveResourceState", function(resourceName, resourceState)
    if "tstudio_pillbox_md" == resourceName and "started" == resourceState then
      if IsPlayerOnPillboxFloor() then
        ActivatePillboxEntitySet()
      end
    end
  end)
end

local function LoadIPLsForFloor(targetFloorIndex, floorsTable)
  TStudioUtils.Debug(
    ("^2[TStudio IPL MANAGER]^7 Loading IPLs for floor: %d"):format(targetFloorIndex)
  )

  for _, iplName in pairs(floorsTable[targetFloorIndex].ipls) do
    TStudioUtils.Debug(
      ("^2[TStudio IPL MANAGER]^7 Requesting IPL: %s"):format(iplName)
    )
    RequestIpl(iplName)
  end

  for floorIndex, floorData in pairs(floorsTable) do
    if floorIndex ~= targetFloorIndex then
      for _, iplName in pairs(floorData.ipls) do
        TStudioUtils.Debug(
          ("^1[TStudio IPL MANAGER]^7 Removing IPL: %s"):format(iplName)
        )
        RemoveIpl(iplName)
      end
    end
  end

  CheckAndActivatePillboxMD()
end

local function SetupPlayerMovedHandler(floorConfig)
  local lastLoadedFloorIndex = nil

  local function OnPlayerMoved()
    local playerCoords, closestFloorIndex, closestDiff

    playerCoords = GetEntityCoords(PlayerPedId())
    closestFloorIndex, closestDiff = GetClosestFloor(playerCoords.z, floorConfig.floors)

    if closestDiff <= 2.5 then
      if closestFloorIndex ~= lastLoadedFloorIndex then
        LoadIPLsForFloor(closestFloorIndex, floorConfig.floors)
        lastLoadedFloorIndex = closestFloorIndex
      end
    end
  end

  RegisterNetEvent("playerMoved")
  AddEventHandler("playerMoved", OnPlayerMoved)
end

Citizen.CreateThread(function()
  local lastKnownPosition = nil
  local wasInArea = false

  while true do
    local currentPosition

    if ZoneUtils then
      currentPosition = ZoneUtils.GetCachedPlayerPosition()
      if currentPosition then
        goto positionReady
      end
    end

    currentPosition = GetEntityCoords(PlayerPedId())

    ::positionReady::

    local previouslyInArea = wasInArea

    local nearPillbox = IsPlayerNearPillbox()
    wasInArea = nearPillbox or wasInArea

    if not nearPillbox then
      local nearOpium = IsPlayerNearOpium()
      wasInArea = nearOpium
    end

    if wasInArea then
      TStudioUtils.Debug("^2[TStudio IPL MANAGER]^7 Player is near a configured area")

      if not lastKnownPosition then
        TriggerEvent("playerMoved")
        lastKnownPosition = currentPosition
      else
        local dx = currentPosition.x - lastKnownPosition.x
        local dy = currentPosition.y - lastKnownPosition.y
        local dz = currentPosition.z - lastKnownPosition.z
        local distSquared = (dx * dx) + (dy * dy) + (dz * dz)

        if distSquared > 1.0 then
          TriggerEvent("playerMoved")
          lastKnownPosition = currentPosition
        end
      end

      Citizen.Wait(500)

    elseif previouslyInArea then
      lastKnownPosition = nil
      TStudioUtils.Debug("^3[TStudio IPL MANAGER]^7 Player left all configured areas")
      Citizen.Wait(2000)

    else
      Citizen.Wait(3000)
    end
  end
end)

TStudioUtils.Debug("^3[TStudio IPL MANAGER]^7 Removing all IPLs during initialization")

for _, floorConfigEntry in pairs(Config.FloorConfigs) do
  for floorIndex, floorData in pairs(floorConfigEntry.floors) do
    local resourceNameStr = floorConfigEntry.resourceName
    if not resourceNameStr then
      resourceNameStr = "unknown"
    end
    resourceNameStr = tostring(resourceNameStr)

    TStudioUtils.Debug(
      ("^1[TStudio IPL MANAGER]^7 Removing IPLs for floor: %d in resource: %s"):format(floorIndex, resourceNameStr)
    )

    for _, iplName in pairs(floorData.ipls) do
      RemoveIpl(iplName)
    end
  end
end

SetupPlayerMovedHandler(Config.FloorConfigs.pillbox)
SetupPlayerMovedHandler(Config.FloorConfigs.opium)





