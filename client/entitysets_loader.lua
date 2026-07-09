



local entitySetsList = Config.EntitySets
if not entitySetsList then
  entitySetsList = {}
end

local function loadEntitySet(setConfig)
  if not (setConfig and setConfig.coords and setConfig.ipl) then
    TStudioUtils.Debug("^1[TStudio ENTITY SETS]^7 Invalid configuration. Skipping...")
    return
  end

  RequestIpl(setConfig.ipl)

  Citizen.CreateThread(function()
    local attempts    = 0
    local maxAttempts = 30   -- wait at most 30 seconds (1 second per attempt)

    while true do
      local iplActive = IsIplActive(setConfig.ipl)
      if not (not iplActive and attempts < maxAttempts) then
        break
      end
      attempts = attempts + 1
      Citizen.Wait(1000)
    end

    if not IsIplActive(setConfig.ipl) then
      TStudioUtils.Debug(
        string.format(
          "^1[TStudio ENTITY SETS]^7 IPL '%s' failed to load after %d seconds",
          setConfig.ipl,
          maxAttempts
        )
      )
      return
    end

    local interiorId = GetInteriorAtCoords(
      setConfig.coords.x,
      setConfig.coords.y,
      setConfig.coords.z
    )

    if IsValidInterior(interiorId) then
      local entitySets = setConfig.entitySets
      if not entitySets then
        entitySets = {}
      end

      for _, entitySet in ipairs(entitySets) do
        if entitySet.enable then
          ActivateInteriorEntitySet(interiorId, entitySet.name)
        else
          DeactivateInteriorEntitySet(interiorId, entitySet.name)
        end
      end

      RefreshInterior(interiorId)

      TStudioUtils.Debug(
        string.format(
          "^2[TStudio ENTITY SETS]^7 Applied entity sets for '%s'",
          setConfig.name
        )
      )
    else
      TStudioUtils.Debug(
        string.format(
          "^1[TStudio ENTITY SETS]^7 Invalid interior for '%s'",
          setConfig.name
        )
      )
    end
  end)
end

for _, setConfig in ipairs(entitySetsList) do
  loadEntitySet(setConfig)
end





