




local keysClassDescriptor = {}
keysClassDescriptor.__class = "RageMenuKeys"
keysClassDescriptor.__type  = "keys"

local keysMeta = {}

function keysMeta.__newindex(tableRef, actionName, keyEvent)
  if keyEvent == "KEY_PRESSED" then
    SendNUIMessage({
      action = "keypress",
      data   = actionName,
    })
  elseif keyEvent == "KEY_RELEASED" then
    SendNUIMessage({
      action = "keyrelease",
      data   = actionName,
    })
  end
end

Keys = setmetatable(keysClassDescriptor, keysMeta)

function RegisterKey(action, description, defaultType, defaultKey)
  local keyDescriptor = {
    action      = action,
    description = description,
    defaultType = defaultType,
    defaultKey  = defaultKey,
  }

  local pressCommandName = string.format("+ragemenu_%s", action)
  RegisterCommand(pressCommandName, function()
    Keys[action] = "KEY_PRESSED"
  end, false)

  local releaseCommandName = string.format("-ragemenu_%s", action)
  RegisterCommand(releaseCommandName, function()
    Keys[action] = "KEY_RELEASED"
  end, false)

  RegisterKeyMapping(
    string.format("+ragemenu_%s", action),
    description,
    defaultType,
    defaultKey
  )

  return keyDescriptor
end

RegisterKey("UP",    "Menu Up",     "KEYBOARD", "UP")
RegisterKey("DOWN",  "Menu Down",   "KEYBOARD", "DOWN")
RegisterKey("LEFT",  "Menu Left",   "KEYBOARD", "LEFT")
RegisterKey("RIGHT", "Menu Right",  "KEYBOARD", "RIGHT")
RegisterKey("ENTER", "Menu Select", "KEYBOARD", "RETURN")
RegisterKey("CLOSE", "Menu Close",  "KEYBOARD", "BACK")





