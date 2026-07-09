



if not Locales then
  Locales = {}
end

function table.sortKeys(inputTable)
  local sortedResult = {}
  local keyList      = {}

  for key in pairs(inputTable) do
    table.insert(keyList, key)
  end

  table.sort(keyList, function(a, b)
    return b < a
  end)

  for _, key in ipairs(keyList) do
    sortedResult[key] = inputTable[key]
  end

  return sortedResult
end

CreateThread(function()
  if Config then
    if Config.ElevatorsEnabled == false then
      print("^5[^3 TStudio Elevator Loader^5]^7 ⏹️ Elevators disabled in config")
      return
    end
  end

  print("^5[^3 TStudio Elevator Loader^5]^7 Script loaded!")
  TStudioUtils.Debug("^5[^3 TStudio Elevator Loader^5]^7 🔎 Checking for elevator configurations...")

  local loadedCount  = 0
  local skippedCount = 0

  local totalResources = GetNumResources()
  local configFilePaths = {}   -- list of "elevators/<name>.lua" paths to process

  for i = 0, totalResources - 1, 1 do
    local resourceName = GetResourceByFindIndex(i)
    if resourceName then
      if string.match(resourceName, "^tstudio_") then
        local strippedName  = string.gsub(resourceName, "^tstudio_", "")
        local configFile    = strippedName .. ".lua"
        local configPath    = "elevators/" .. configFile

        local fileContent = LoadResourceFile(GetCurrentResourceName(), configPath)
        if fileContent then
          table.insert(configFilePaths, configPath)
        end
      end
    end
  end

  TStudioUtils.Debug(
    string.format(
      "^5[^3 TStudio Elevator Loader^5]^7 Found %d elevator config(s) to process",
      #configFilePaths
    )
  )

  for _, configPath in ipairs(configFilePaths) do
    local fileContent = LoadResourceFile(GetCurrentResourceName(), configPath)

    if fileContent then
      local compiledChunk, compileError = load(fileContent)

      if compiledChunk then
        local ok, configData = pcall(compiledChunk)

        if ok and configData then
          local resourceState = GetResourceState(configData.resourceName)

          if resourceState == "started" or resourceState == "starting" then
            TStudioUtils.Debug(
              string.format(
                "^5[^3 TStudio Elevator Loader^5]^7 Loading elevators for: ^2%s^7",
                configData.resourceName
              )
            )

            local localeCode = "en"
            if Config and Config.Locale then
              localeCode = Config.Locale
            end

            local localeStrings = nil
            if configData.locales then
              localeStrings = configData.locales[localeCode]
            end

            if not localeStrings then
              print(
                string.format(
                  "^5[^3 TStudio Elevator Loader^5]^7 ⚠️ Warning: No '%s' locale found for ^1%s^7, skipping",
                  localeCode,
                  configData.resourceName
                )
              )
              skippedCount = skippedCount + 1

            else
              if not configData.marker then
                print(
                  string.format(
                    "^5[^3 TStudio Elevator Loader^5]^7 ⚠️ Warning: No marker config found for ^1%s^7, skipping",
                    configData.resourceName
                  )
                )
                skippedCount = skippedCount + 1

              else
                for _, elevatorDef in ipairs(configData.elevators) do
                  Elevator.new({
                    floors  = elevatorDef.floors,
                    locale  = localeStrings,
                    marker  = configData.marker,
                    header  = configData.header,
                  })
                end

                local carElevatorCount = 0

                if configData.carElevators and #configData.carElevators > 0 then
                  local carMarker = configData.carMarker
                  if not carMarker then
                    carMarker = {
                      type   = 1,
                      r      = 128,
                      g      = 64,
                      b      = 0,
                      alpha  = 100,
                      scaleX = 3.0,
                      scaleY = 3.0,
                      scaleZ = 0.5,
                    }
                  end

                  for _, carElevatorDef in ipairs(configData.carElevators) do
                    CarElevator.new({
                      sources     = carElevatorDef.sources,
                      destination = carElevatorDef.destination,
                      locale      = localeStrings,
                      carMarker   = carMarker,
                      header      = configData.header,
                    })
                    carElevatorCount = carElevatorCount + 1
                  end
                end

                TStudioUtils.Debug(
                  string.format(
                    "^5[^3 TStudio Elevator Loader^5]^7 ✅ Loaded %d elevator(s) + %d car elevator(s) for ^2%s^7",
                    #configData.elevators,
                    carElevatorCount,
                    configData.resourceName
                  )
                )

                loadedCount = loadedCount + 1
              end
            end

          else
            local stateLabel = resourceState
            if not resourceState then
              stateLabel = "not found"
            end

            TStudioUtils.Debug(
              string.format(
                "^5[^3 TStudio Elevator Loader^5]^7 ⏭️ Skipping ^3%s^7 (resource state: %s)",
                configData.resourceName,
                stateLabel
              )
            )
            skippedCount = skippedCount + 1
          end

        else
          print(
            string.format(
              "^5[^3 TStudio Elevator Loader^5]^7 ❌ Error executing config %s: %s",
              configPath,
              tostring(configData)
            )
          )
        end

      else
        print(
          string.format(
            "^5[^3 TStudio Elevator Loader^5]^7 ❌ Error loading config %s: %s",
            configPath,
            tostring(compileError)
          )
        )
      end

    else
      TStudioUtils.Debug(
        string.format(
          "^5[^3 TStudio Elevator Loader^5]^7 ❌ Config file not found: %s",
          configPath
        )
      )
    end
  end

  TStudioUtils.Debug(
    string.format(
      "^5[^3 TStudio Elevator Loader^5]^7 ✅ Finished! Loaded: ^2%d^7 | Skipped: ^3%d^7",
      loadedCount,
      skippedCount
    )
  )
end)





