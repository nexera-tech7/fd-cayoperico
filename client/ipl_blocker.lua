



local function processInteriorList(interiorList)
  for i = 1, #interiorList, 1 do
    local entry = interiorList[i]

    if entry.enabled then
      local success = false

      if entry.name then
        if entry.coords then
          local interiorId = GetInteriorAtCoordsWithType(
            entry.coords.x,
            entry.coords.y,
            entry.coords.z,
            entry.name
          )

          if interiorId and interiorId ~= 0 then
            DisableInterior(interiorId, true)
            UnpinInterior(interiorId)

            TStudioUtils.Debug(
              string.format(
                "^1[TStudio IPL BLOCKER]^7 Successfully disabled interior %s (ID: %d)",
                entry.name,
                interiorId
              )
            )

            success = true
          end
        end
      end

      if not success then
        local iplName = entry.ipl
        if not iplName then
          iplName = entry.name
        end

        if iplName then
          if IsIplActive(iplName) then
            RemoveIpl(iplName)

            local locationLabel
            if entry.coords then
              locationLabel = "at " .. tostring(entry.coords)
            else
              locationLabel = "(global)"
            end

            TStudioUtils.Debug(
              string.format(
                "^1[TStudio IPL BLOCKER]^7 Successfully removed IPL %s %s",
                iplName,
                locationLabel
              )
            )

            success = true
          end
        end
      end

      if not success then
        if Config.Debug then
          local displayName = entry.name
          if not displayName then
            displayName = entry.ipl
            if not displayName then
              displayName = "unknown"
            end
          end

          local locationLabel
          if entry.coords then
            locationLabel = "at " .. tostring(entry.coords)
          else
            locationLabel = "(global)"
          end

          TStudioUtils.Debug(
            string.format(
              "^1[TStudio IPL BLOCKER]^7 Failed to block interior/IPL %s %s",
              displayName,
              locationLabel
            )
          )
        end
      end

    else
      if Config.Debug then
        local displayName = entry.name
        if not displayName then
          displayName = entry.ipl
          if not displayName then
            displayName = "unknown"
          end
        end

        local locationLabel
        if entry.coords then
          locationLabel = "at " .. tostring(entry.coords)
        else
          locationLabel = "(no location)"
        end

        TStudioUtils.Debug(
          string.format(
            "^3[TStudio IPL BLOCKER]^7 Skipping disabled interior %s %s",
            displayName,
            locationLabel
          )
        )
      end
    end

  end
end

local interiorBlockingDone = false

local function processActiveResources(activeResources)
  if interiorBlockingDone then
    TStudioUtils.Debug("^3[TStudio IPL BLOCKER]^7 Interiors already processed, skipping...")
    return
  end

  if not (activeResources and #activeResources ~= 0) then
    TStudioUtils.Debug(
      "^2[TStudio IPL BLOCKER]^7 No active resources reported by server, not processing any interiors."
    )
    return
  end

  TStudioUtils.Debug("^2[TStudio IPL BLOCKER]^7 Processing interiors for active resources only...")

  for _, resourceName in ipairs(activeResources) do
    local interiorDefs = Config.Interiors[resourceName]

    if interiorDefs then
      TStudioUtils.Debug(
        string.format(
          "^2[TStudio IPL BLOCKER]^7 Processing interiors for resource: %s",
          resourceName
        )
      )

      processInteriorList(interiorDefs)
    else
      TStudioUtils.Debug(
        string.format(
          "^3[TStudio IPL BLOCKER]^7 Resource %s not found in config, skipping",
          resourceName
        )
      )
    end
  end

  interiorBlockingDone = true

  TStudioUtils.Debug("^2[TStudio IPL BLOCKER]^7 Interior blocking process completed")
end

RegisterNetEvent("tstudio_zmapdata:resourcesReady", function(activeResources)
  TStudioUtils.Debug(
    "^2[TStudio IPL BLOCKER]^7 Received resources ready notification from server"
  )
  processActiveResources(activeResources)
end)





