

RegisterNetEvent("checkResourceState", function(resourceName)
  local state = GetResourceState(resourceName)
  TriggerClientEvent("receiveResourceState", source, resourceName, state)
end)

RegisterNetEvent("privacy_glass:toggleGlass", function(toggleState, interiorId)
  TriggerClientEvent("privacy_glass:updateGlass", -1, toggleState, interiorId)
end)

RegisterNetEvent("privacy_glass:updateGlass", function(toggleState, targetInteriorId)
  local playerInteriorId = GetInteriorFromEntity(PlayerPedId())

  if playerInteriorId == 0 then
    return
  end

  if playerInteriorId ~= targetInteriorId then
    return
  end

  LoadInterior(playerInteriorId)
  while true do
    if IsInteriorReady(playerInteriorId) then
      break
    end
    Citizen.Wait(50)
  end

  local entitySetA = Config.PrivacySwitch.entitySetA  -- e.g. opaque/privacy glass set
  local entitySetB = Config.PrivacySwitch.entitySetB  -- e.g. transparent/normal glass set

  if toggleState == "on" then
    if IsInteriorEntitySetActive(playerInteriorId, entitySetA) then
      DeactivateInteriorEntitySet(playerInteriorId, entitySetA)
    end
    ActivateInteriorEntitySet(playerInteriorId, entitySetB)
  else
    if IsInteriorEntitySetActive(playerInteriorId, entitySetB) then
      DeactivateInteriorEntitySet(playerInteriorId, entitySetB)
    end
    ActivateInteriorEntitySet(playerInteriorId, entitySetA)
  end

  RefreshInterior(playerInteriorId)
end)





