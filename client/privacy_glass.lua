



local glassState = "off"

local function togglePrivacyGlass()
  local interiorId = GetInteriorFromEntity(PlayerPedId())

  if interiorId == 0 then
    return
  end

  if glassState == "off" then
    glassState = "on"
  else
    glassState = "off"
  end

  TriggerServerEvent("privacy_glass:toggleGlass", glassState, interiorId)
end

Citizen.CreateThread(function()
  local helpText          = "Press ~INPUT_CONTEXT~ to toggle privacy glass"
  local helpTextRegistered = false   -- tracks whether AddTextEntry has been called

  while true do
    local playerPed = PlayerPedId()

    local playerPos
    if ZoneUtils then
      playerPos = ZoneUtils.GetCachedPlayerPosition()
    end

    if not playerPos then
      playerPos = GetEntityCoords(playerPed)
    end

    ::lbl_16::

    local isNearAny      = false      -- true when within 5m (distSq < 25) of any switch
    local closestDistSq  = math.huge  -- squared distance to the nearest switch
    local closestSwitch  = nil        -- position table of the nearest switch

    for _, switchPos in pairs(Config.PrivacySwitch.positions) do
      local dx     = playerPos.x - switchPos.x
      local dy     = playerPos.y - switchPos.y
      local dz     = playerPos.z - switchPos.z
      local distSq = dx * dx + dy * dy + dz * dz

      if closestDistSq > distSq then
        closestDistSq = distSq
        closestSwitch = switchPos
      end

      if distSq < 25 then
        isNearAny = true
      end
    end

    if isNearAny and closestSwitch then
      local closestDist = math.sqrt(closestDistSq)

      if closestDist < 5.0 then
        DrawMarker(
          Config.PrivacySwitch.marker.type,
          closestSwitch.x,
          closestSwitch.y,
          closestSwitch.z,
          0.0, 0.0, 0.0,                    -- direction vector
          0.0, 0.0, 0.0,                    -- rotation
          0.6, 0.6, 0.6,                    -- scale X/Y/Z
          Config.PrivacySwitch.marker.r,
          Config.PrivacySwitch.marker.g,
          Config.PrivacySwitch.marker.b,
          Config.PrivacySwitch.marker.alpha,
          false,                            -- bobUpDown
          true,                             -- faceCamera
          2,                                -- p19
          false,                            -- rotate
          nil,                              -- textureDict
          false                             -- textureStep
        )

        if closestDist < Config.PrivacySwitch.range then
          if not helpTextRegistered then
            AddTextEntry("HelpNotify", helpText)
            helpTextRegistered = true
          end

          DisplayHelpTextThisFrame("HelpNotify", false)

          if IsControlJustReleased(0, 38) then
            togglePrivacyGlass()
          end
        end

        Wait(0)

      else
        helpTextRegistered = false
        Wait(10)
      end

    else
      helpTextRegistered = false

      if closestDistSq < 2500 then
        Wait(500)
      elseif closestDistSq < 10000 then
        Wait(2000)
      else
        Wait(5000)
      end
    end

    if not isNearAny then
      helpTextRegistered = false
    end
  end
end)





