



print("^5[^3 TStudio Elevator^5]^7 Loading Elevator.lua...")

Elevator = {}
Elevator.__index = Elevator

function Elevator.new(config)
  local self = setmetatable({}, Elevator)

  self.floors   = config.floors
  self.thread   = false
  self.locale   = config.locale
  self.marker   = config.marker
  self.header   = config.header

  self.floors   = table.sortKeys(self.floors)

  self.threadId = nil

  local gradientHeader = nil
  if self.header then
    if self.header.topColor then
      if self.header.bottomColor then
        TStudioUtils.Debug(
          string.format(
            "^2[Elevator]^7 Creating gradient: %d %d %d",
            self.header.topColor.r,
            self.header.topColor.g,
            self.header.topColor.b
          )
        )

        gradientHeader = {
          topColor = {
            r = self.header.topColor.r,
            g = self.header.topColor.g,
            b = self.header.topColor.b,
          },
          bottomColor = {
            r = self.header.bottomColor.r,
            g = self.header.bottomColor.g,
            b = self.header.bottomColor.b,
          },
        }
      end
    end
  else
    TStudioUtils.Debug("^1[Elevator]^7 No header gradient configured")
  end

  self.menu = RageMenu:CreateMenu(
    self.locale["menu-title"],
    self.locale["menu-description"],
    nil, nil, nil,
    gradientHeader
  )

  for floorKey, floorData in pairs(self.floors) do
    local button = self.menu:AddButton(
      floorData.name,
      string.format(self.locale["floor-description"], floorData.name),
      self.locale["floor-label"]
    )

    button:On("click", function(buttonArg)
      local floor       = self.floors[floorKey]
      local playerPed   = PlayerPedId()
      local playerCoords = GetEntityCoords(playerPed)

      local floorVec = vector3(floor.pos.x, floor.pos.y, floor.pos.z)
      local delta    = playerCoords - floorVec
      local distance = #delta

      if currentFloor ~= floorKey then
        DoScreenFadeOut(300)
        while true do
          if IsScreenFadedOut() then
            break
          end
          Wait(100)
        end

        SetEntityCoordsNoOffset(
          PlayerPedId(),
          floor.pos.x, floor.pos.y, floor.pos.z,
          true, true, false
        )
        SetEntityHeading(PlayerPedId(), floor.pos.w)

        DoScreenFadeIn(300)

        currentFloor = floorKey
      end
    end)
  end

  self:StartThread()

  return self
end

function Elevator:OpenMenu()
  RageMenu:OpenMenu(self.menu)
end

function Elevator:StopThread()
  self.thread   = false
  self.threadId = nil
end

function Elevator:StartThread()
  if self.thread then
    return
  end
  self.thread = true

  CreateThread(function()
    while true do
      if not self.thread then
        break
      end

      local playerPos
      if ZoneUtils then
        playerPos = ZoneUtils.GetCachedPlayerPosition()
      end

      if not playerPos then
        playerPos = GetEntityCoords(PlayerPedId())
      end

      ::lbl_16::

      local closestFloorKey = nil        -- key of the nearest floor
      local closestDistSq   = math.huge  -- squared distance to nearest floor
      local isNearAny       = false      -- true when within 4m (distSq < 16) of any floor

      for floorKey, floorData in pairs(self.floors) do
        local floorVec = vector3(floorData.pos.x, floorData.pos.y, floorData.pos.z)

        local dx     = playerPos.x - floorVec.x
        local dy     = playerPos.y - floorVec.y
        local dz     = playerPos.z - floorVec.z
        local distSq = dx * dx + dy * dy + dz * dz

        if closestDistSq > distSq then
          closestDistSq   = distSq
          closestFloorKey = floorKey
        end

        if distSq < 16 then
          isNearAny = true
        end
      end

      if closestFloorKey and closestDistSq < 4 then
        local closestFloor = self.floors[closestFloorKey]
        local closestDist  = math.sqrt(closestDistSq)

        DrawMarker(
          self.marker.type,
          closestFloor.pos.x,
          closestFloor.pos.y,
          closestFloor.pos.z,
          0.0, 0.0, 0.0,          -- direction vector
          0.0, 0.0, 0.0,          -- rotation
          0.6, 0.6, 0.6,          -- scale X/Y/Z
          self.marker.r,
          self.marker.g,
          self.marker.b,
          self.marker.alpha,
          false,                   -- bobUpDown
          true,                    -- faceCamera
          2,                       -- p19
          false,                   -- rotate
          nil,                     -- textureDict
          false                    -- textureStep
        )

        if closestDist < 1 then
          if Config and Config.CustomHelpNotify then
            if type(Config.CustomHelpNotify) == "function" then
              Config.CustomHelpNotify(self.locale["elevator-help-notify"])
            end
          else
            AddTextEntry("HelpNotify", self.locale["elevator-help-notify"])
            DisplayHelpTextThisFrame("HelpNotify", false)
          end

          if IsControlJustReleased(0, 38) then
            TStudioUtils.Debug(
              string.format(
                "^2[Elevator]^7 E key pressed! Opening menu for floor index: %s",
                tostring(closestFloorKey)
              )
            )
            self:OpenMenu(closestFloorKey)
          end

        else
          if RageMenu:IsOpen() then
            RageMenu:CloseAll()
          end
        end

        Wait(0)

      elseif isNearAny then
        Wait(250)

      else
        if closestDistSq < 10000 then
          Wait(1000)
        else
          Wait(2000)
        end
      end
    end
  end)
end





