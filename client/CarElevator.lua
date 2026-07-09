



print("^5[^3 TStudio Car Elevator^5]^7 Loading CarElevator.lua...")

CarElevator = {}
CarElevator.__index = CarElevator

function CarElevator.new(config)
  local self = setmetatable({}, CarElevator)

  self.sources     = config.sources
  self.destination = config.destination
  self.locale      = config.locale
  self.carMarker   = config.carMarker
  self.header      = config.header

  self.thread   = false
  self.threadId = nil

  local gradientHeader = nil
  if self.header then
    if self.header.topColor then
      if self.header.bottomColor then
        TStudioUtils.Debug(
          string.format(
            "^2[CarElevator]^7 Creating gradient: %d %d %d",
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
  end

  local menuTitle       = self.locale["car-menu-title"]
  if not menuTitle then
    menuTitle = "Car Elevator"
  end

  local menuDescription = self.locale["car-menu-description"]
  if not menuDescription then
    menuDescription = "Vehicle Transport"
  end

  self.menu = RageMenu:CreateMenu(menuTitle, menuDescription, nil, nil, nil, gradientHeader)

  local floorDescription = self.locale["car-floor-description"]
  if not floorDescription then
    floorDescription = "Drive to %s"
  end

  local floorLabel = self.locale["floor-label"]
  if not floorLabel then
    floorLabel = "⬤"   -- Unicode bullet / floor icon (UTF-8: 0xE2 0x9E 0xA4)
  end

  local destinationButton = self.menu:AddButton(
    self.destination.name,
    string.format(floorDescription, self.destination.name),
    floorLabel
  )

  destinationButton:On("click", function(buttonArg)
    self:TeleportVehicle(self.destination.pos)
  end)

  self:StartThread()

  return self
end

function CarElevator:TeleportVehicle(destPos)
  local playerPed = PlayerPedId()
  local vehicle   = GetVehiclePedIsIn(playerPed, false)

  if vehicle == 0 then
    return
  end

  DoScreenFadeOut(300)

  while true do
    if IsScreenFadedOut() then
      break
    end
    Wait(100)
  end

  SetEntityCoordsNoOffset(vehicle, destPos.x, destPos.y, destPos.z, true, true, false)
  SetEntityHeading(vehicle, destPos.w)

  Wait(200)

  DoScreenFadeIn(300)
end

function CarElevator:OpenMenu()
  RageMenu:OpenMenu(self.menu)
end

function CarElevator:StopThread()
  self.thread   = false
  self.threadId = nil
end

function CarElevator:StartThread()
  if self.thread then
    return
  end
  self.thread = true

  local markerType  = self.carMarker.type
  if not markerType then markerType = 1 end

  local markerR = self.carMarker.r
  if not markerR then markerR = 128 end

  local markerG = self.carMarker.g
  if not markerG then markerG = 64 end

  local markerB = self.carMarker.b
  if not markerB then markerB = 0 end

  local markerAlpha = self.carMarker.alpha
  if not markerAlpha then markerAlpha = 100 end

  local markerScaleX = self.carMarker.scaleX
  if not markerScaleX then markerScaleX = 3.0 end

  local markerScaleY = self.carMarker.scaleY
  if not markerScaleY then markerScaleY = 3.0 end

  local markerScaleZ = self.carMarker.scaleZ
  if not markerScaleZ then markerScaleZ = 0.5 end

  local drawDistanceSq  = 36.0   -- 6m  - draw marker within this radius
  local nearDistanceSq  = 16.0   -- 4m  - trigger interaction prompt within this radius
  local closeRangeSq    = 16.0   -- 4m  - considered "close" for slower poll waits

  local allPoints = {}

  for index, source in pairs(self.sources) do
    table.insert(allPoints, {
      pos       = source.pos,
      pointType = "source",
      index     = index,
      name      = source.name,
    })
  end

  table.insert(allPoints, {
    pos       = self.destination.pos,
    pointType = "destination",
    index     = 0,
    name      = self.destination.name,
  })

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
      local playerPed       = PlayerPedId()
      local closestPoint    = nil
      local closestDistSq   = math.huge
      local isCloseToAny    = false   -- true when player is within nearDistanceSq of any point

      for _, point in ipairs(allPoints) do
        local dx     = playerPos.x - point.pos.x
        local dy     = playerPos.y - point.pos.y
        local dz     = playerPos.z - point.pos.z
        local distSq = dx * dx + dy * dy + dz * dz

        if closestDistSq > distSq then
          closestDistSq = distSq
          closestPoint  = point
        end

        if distSq < closeRangeSq then
          isCloseToAny = true
        end
      end

      if closestPoint then
        if closestDistSq < drawDistanceSq then
          local closestDist = math.sqrt(closestDistSq)

          DrawMarker(
            markerType,
            closestPoint.pos.x,
            closestPoint.pos.y,
            closestPoint.pos.z - 0.95,   -- slight vertical offset
            0.0, 0.0, 0.0,               -- direction vector
            0.0, 0.0, 0.0,               -- rotation
            markerScaleX, markerScaleY, markerScaleZ,
            markerR, markerG, markerB, markerAlpha,
            false,   -- bobUpDown
            true,    -- faceCamera
            2,       -- p19
            false,   -- rotate
            nil,     -- textureDict
            false    -- textureStep
          )

          if closestDist < 4.0 then
            if not IsPedInAnyVehicle(playerPed, false) then
              local noVehicleMsg = self.locale["car-no-vehicle"]
              if not noVehicleMsg then
                noVehicleMsg = "You need a vehicle to use this elevator"
              end

              if Config and Config.CustomHelpNotify then
                if type(Config.CustomHelpNotify) == "function" then
                  Config.CustomHelpNotify(noVehicleMsg)
                end
              else
                AddTextEntry("CarElevNoVeh", noVehicleMsg)
                DisplayHelpTextThisFrame("CarElevNoVeh", false)
              end

            else
              if closestPoint.pointType == "source" then
                local helpMsg = self.locale["car-help-notify"]
                if not helpMsg then
                  helpMsg = "~INPUT_CONTEXT~ Use Car Elevator"
                end

                if Config and Config.CustomHelpNotify then
                  if type(Config.CustomHelpNotify) == "function" then
                    Config.CustomHelpNotify(helpMsg)
                  end
                else
                  AddTextEntry("CarElevHelp", helpMsg)
                  DisplayHelpTextThisFrame("CarElevHelp", false)
                end

                if IsControlJustReleased(0, 38) then
                  TStudioUtils.Debug(
                    string.format("^2[CarElevator]^7 E pressed at source '%s'", closestPoint.name)
                  )
                  self:OpenMenu()
                end

              elseif closestPoint.pointType == "destination" then
                local returnMsg = self.locale["car-help-return"]
                if not returnMsg then
                  returnMsg = "~INPUT_CONTEXT~ Return"
                end

                if Config and Config.CustomHelpNotify then
                  if type(Config.CustomHelpNotify) == "function" then
                    Config.CustomHelpNotify(returnMsg)
                  end
                else
                  AddTextEntry("CarElevReturn", returnMsg)
                  DisplayHelpTextThisFrame("CarElevReturn", false)
                end

                if IsControlJustReleased(0, 38) then
                  local sourceKeys = {}
                  for key, _ in pairs(self.sources) do
                    table.insert(sourceKeys, key)
                  end

                  local randomKey    = sourceKeys[math.random(1, #sourceKeys)]
                  local randomSource = self.sources[randomKey]

                  TStudioUtils.Debug(
                    string.format("^2[CarElevator]^7 Returning to random source '%s'", randomSource.name)
                  )

                  self:TeleportVehicle(randomSource.pos)
                end
              end
            end
          else
            if RageMenu:IsOpen() then
              RageMenu:CloseAll()
            end
          end

          Wait(0)

        elseif isCloseToAny then
          Wait(250)
        else
          if closestDistSq < 10000 then
            Wait(1000)
          else
            Wait(2000)
          end
        end
      end
    end
  end)
end





