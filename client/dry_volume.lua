



local function isResourceStarted(resourceName)
  local state = GetResourceState(resourceName)
  return state == "started"
end

local function loadDryVolumes()
  if not Config.DryVolumes then
    TStudioUtils.Debug("^3[TStudio DRY VOLUME]^7 No dry volumes configured")
    return
  end

  local totalCreated = 0

  for resourceName, volumeList in pairs(Config.DryVolumes) do
    if isResourceStarted(resourceName) then
      TStudioUtils.Debug(
        string.format(
          "^2[TStudio DRY VOLUME]^7 Loading dry volumes for resource: %s",
          resourceName
        )
      )

      for _, volumeDef in ipairs(volumeList) do
        Citizen.CreateThread(function()
          CreateDryVolume(
            volumeDef.minX,
            volumeDef.minY,
            volumeDef.minZ,
            volumeDef.maxX,
            volumeDef.maxY,
            volumeDef.maxZ
          )

          totalCreated = totalCreated + 1

          local volumeName = volumeDef.name
          if not volumeName then
            volumeName = "Unnamed"
          end

          TStudioUtils.Debug(
            string.format(
              "^2[TStudio DRY VOLUME]^7 Created dry volume: %s",
              volumeName
            )
          )
        end)
      end

    else
      TStudioUtils.Debug(
        string.format(
          "^3[TStudio DRY VOLUME]^7 Skipping dry volumes for inactive resource: %s",
          resourceName
        )
      )
    end
  end

  if totalCreated > 0 then
    TStudioUtils.Debug(
      string.format(
        "^2[TStudio DRY VOLUME]^7 Successfully loaded %d dry volume(s)",
        totalCreated
      )
    )
  end
end

Citizen.CreateThread(function()
  loadDryVolumes()
end)





