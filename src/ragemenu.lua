



local function sendNUIMessage(msg)
  SendNUIMessage(msg)
end

local function registerNUICallback(name, handler)
  RageMenu.NUICallbacks[name] = handler
end

RageMenu = setmetatable(
  {
    __class           = "RageMenu",
    __type            = "RageMenu",
    CurrentMenu       = nil,
    CurrentResourceName = GetCurrentResourceName(),
    Loaded            = false,
    Menus             = {},
    OpenedMenus       = {},
    NUICallbacks      = {},
  },
  {}  -- empty metatable (no special metamethods needed at top level)
)

function RageMenu.RegisterKey(self, description, commandSuffix, label, callback)
  RegisterKeyMapping(
    string.format("keys-%s", commandSuffix),
    label,
    "keyboard",
    description
  )

  RegisterCommand(
    string.format("keys-%s", commandSuffix),
    function()
      if callback ~= nil then
        callback()
      end
    end,
    false
  )
end

function RageMenu.CreateMenu(self, title, subtitle, position, banner, maxItems, headerGradient)
  local menu = {}

  menu.uuid     = RageMenu:GenerateUUID()
  menu.resource = GetCurrentResourceName()
  menu.title    = title
  menu.subtitle = subtitle

  local resolvedMaxItems = maxItems
  if not maxItems then
    resolvedMaxItems = 10
  end
  menu.maxItems = resolvedMaxItems

  local resolvedPosition = position
  if not position then
    resolvedPosition = "top-left"
  end
  menu.position = resolvedPosition

  menu.banner         = banner
  menu.headerGradient = headerGradient
  menu.items          = {}

  function menu:AddPlaceholder(placeholderName)
    local item       = {}
    item.uuid        = RageMenu:GenerateUUID()
    item.name        = placeholderName
    item.type        = "placeholder"

    function item:Update(newName)
      local oldItem   = self
      local newItem   = {}
      newItem.uuid    = oldItem.uuid
      newItem.name    = newName or oldItem.name
      newItem.type    = "placeholder"

      sendNUIMessage({
        action = "updateItem",
        data   = {
          menuUUID = RageMenu.CurrentMenu.uuid,
          oldItem  = oldItem,
          newItem  = newItem,
        },
      })
    end

    table.insert(self.items, item)
    return item
  end

  function menu:AddSubmenu(submenuObj, name, description, rightLabel, disabled, background)
    submenuObj.parent = self

    local item          = {}
    item.uuid           = RageMenu:GenerateUUID()
    item.name           = name
    item.description    = description
    item.background     = background
    item.rightLabel     = rightLabel
    item.disabled       = disabled
    item.type           = "button"
    item.submenu        = submenuObj.uuid
    item._events        = {}

    function item:On(eventName, handler)
      if not self._events[eventName] then
        self._events[eventName] = {}
      end
      table.insert(self._events[eventName], handler)
    end

    function item:Trigger(eventName, ...)
      if self._events[eventName] then
        for _, handler in pairs(self._events[eventName]) do
          handler(...)
        end
      end
    end

    table.insert(self.items, item)
    return item
  end

  function menu:AddButton(name, description, rightLabel, disabled, background)
    local item          = {}
    item.uuid           = RageMenu:GenerateUUID()
    item.name           = name
    item.description    = description
    item.background     = background
    item.rightLabel     = rightLabel
    item.disabled       = disabled
    item.type           = "button"
    item._events        = {}

    function item:On(eventName, handler)
      if not self._events[eventName] then
        self._events[eventName] = {}
      end
      table.insert(self._events[eventName], handler)
    end

    function item:Trigger(eventName, ...)
      if self._events[eventName] then
        for _, handler in pairs(self._events[eventName]) do
          handler(...)
        end
      end
    end

    function item:AddSidePanel(panelTitle, panelImage, panelItems, panelBackground)
      self.sidepanel = {
        title  = panelTitle,
        image  = panelImage,
        items  = panelItems,
      }
    end

    function item:Update(newName, newDescription, newRightLabel, newBackground)
      local oldItem       = self
      local newItem       = {}
      newItem.uuid        = oldItem.uuid
      newItem.name        = newName        or oldItem.name
      newItem.description = newDescription or oldItem.description
      newItem.background  = newBackground  or oldItem.background
      newItem.rightLabel  = newRightLabel  or oldItem.rightLabel
      newItem.type        = "button"
      newItem._events     = oldItem._events

      sendNUIMessage({
        action = "updateItem",
        data   = {
          menuUUID = RageMenu.CurrentMenu.uuid,
          oldItem  = oldItem,
          newItem  = newItem,
        },
      })
    end

    table.insert(self.items, item)
    return item
  end

  function menu:AddSlider(name, description, background, sliderMin, sliderMax, sliderValue, sliderStep)
    local item        = {}
    item.uuid         = RageMenu:GenerateUUID()
    item.name         = name
    item.description  = description
    item.background   = background
    item.type         = "slider"

    local resolvedMin = sliderMin
    if not sliderMin then resolvedMin = 0 end

    local resolvedMax = sliderMax
    if not sliderMax then resolvedMax = 100 end

    local resolvedValue = sliderValue
    if not sliderValue then resolvedValue = 0 end

    local resolvedStep = sliderStep
    if not sliderStep then resolvedStep = 1 end

    item.other = {
      min   = resolvedMin,
      max   = resolvedMax,
      value = resolvedValue,
      step  = resolvedStep,
    }

    item._events = {}

    function item:On(eventName, handler)
      if not self._events[eventName] then
        self._events[eventName] = {}
      end
      table.insert(self._events[eventName], handler)
    end

    function item:Trigger(eventName, ...)
      if self._events[eventName] then
        for _, handler in pairs(self._events[eventName]) do
          handler(...)
        end
      end
    end

    table.insert(self.items, item)
    return item
  end

  function menu:AddList(name, description, background, listItems, selectedIndex)
    local item        = {}
    item.uuid         = RageMenu:GenerateUUID()
    item.name         = name
    item.description  = description
    item.background   = background
    item.type         = "list"

    local resolvedItems = listItems
    if not listItems then
      resolvedItems = {}
    end

    local resolvedCurrent = selectedIndex - 1
    if not resolvedCurrent then
      resolvedCurrent = 0
    end

    item.other = {
      type    = type,   -- NOTE: original code stored the global `type` function here
      items   = resolvedItems,
      current = resolvedCurrent,
    }

    item._events = {}

    function item:On(eventName, handler)
      if not self._events[eventName] then
        self._events[eventName] = {}
      end
      table.insert(self._events[eventName], handler)
    end

    function item:Trigger(eventName, ...)
      if self._events[eventName] then
        for _, handler in pairs(self._events[eventName]) do
          handler(...)
        end
      end
    end

    table.insert(self.items, item)
    return item
  end

  function menu:AddCheckbox(name, description, background, checked)
    local item        = {}
    item.uuid         = RageMenu:GenerateUUID()
    item.name         = name
    item.description  = description
    item.background   = background
    item.type         = "checkbox"

    local resolvedChecked = checked
    if not checked then
      resolvedChecked = false
    end

    item.other   = { checked = resolvedChecked }
    item._events = {}

    function item:On(eventName, handler)
      if not self._events[eventName] then
        self._events[eventName] = {}
      end
      table.insert(self._events[eventName], handler)
    end

    function item:Trigger(eventName, ...)
      if self._events[eventName] then
        for _, handler in pairs(self._events[eventName]) do
          handler(...)
        end
      end
    end

    table.insert(self.items, item)
    return item
  end

  function menu:RemoveItem(targetItem)
    for idx, item in pairs(self.items) do
      if item.uuid == targetItem.uuid then
        table.remove(self.items, idx)
        menu:Reopen()
      end
    end
  end

  function menu:Reopen()
    RageMenu:Close(menu)
    Wait(100)
    RageMenu:OpenMenu(menu)
  end

  table.insert(RageMenu.Menus, menu)

  return menu
end

function RageMenu.OpenMenu(self, menuObj)
  if not (menuObj and menuObj.uuid) then
    return
  end

  local serialisedItems = {}
  for _, item in pairs(menuObj.items) do
    local serialisedItem = {}
    for key, value in pairs(item) do
      if type(value) ~= "function" and key ~= "_events" then
        serialisedItem[key] = value
      end
    end
    table.insert(serialisedItems, serialisedItem)
  end

  local serialisedGradient = nil
  if menuObj.headerGradient and menuObj.headerGradient.topColor and menuObj.headerGradient.bottomColor then
    serialisedGradient = {
      topColor = {
        r = menuObj.headerGradient.topColor.r,
        g = menuObj.headerGradient.topColor.g,
        b = menuObj.headerGradient.topColor.b,
      },
      bottomColor = {
        r = menuObj.headerGradient.bottomColor.r,
        g = menuObj.headerGradient.bottomColor.g,
        b = menuObj.headerGradient.bottomColor.b,
      },
    }
  end

  local nuiPayload = {
    uuid           = menuObj.uuid,
    resource       = menuObj.resource,
    title          = menuObj.title,
    subtitle       = menuObj.subtitle,
    maxItems       = menuObj.maxItems,
    position       = menuObj.position,
    banner         = menuObj.banner,
    headerGradient = serialisedGradient,
    items          = serialisedItems,
  }

  sendNUIMessage({
    action = "setVisible",
    data   = {
      visible = true,
      data    = nuiPayload,
    },
  })

  RageMenu.CurrentMenu = menuObj
  table.insert(RageMenu.OpenedMenus, menuObj)
end

function RageMenu.Close(self, menuObj)
  if RageMenu.CurrentMenu then
    sendNUIMessage({
      action = "setVisible",
      data   = {
        visible = false,
        data    = {},
      },
    })
    RageMenu.CurrentMenu = nil
    RageMenu:RemoveOpenedMenu(menuObj.uuid)
  end
end

function RageMenu.CloseAll(self)
  if RageMenu.CurrentMenu then
    sendNUIMessage({
      action = "setVisible",
      data   = {
        visible = false,
        data    = {},
      },
    })
    RageMenu.OpenedMenus = {}
    RageMenu.CurrentMenu = nil
  end
end

function RageMenu.GoBack(self, data)
  if not data then
    return
  end

  local previousMenu = RageMenu.CurrentMenu
  local hasParent    = (data ~= nil)   -- data truthy means there is a menu to return to

  RageMenu:Close(previousMenu)
  RageMenu:PlaySound("Back")

  if hasParent and previousMenu then
    return RageMenu:OpenMenu(previousMenu.parent)
  end
end

function RageMenu.SelectItem(self, itemObj)
  if not RageMenu.CurrentMenu then
    return
  end

  for _, item in pairs(RageMenu.CurrentMenu.items) do
    if item.uuid == itemObj.uuid then
      if item.disabled then
        return RageMenu:PlaySound("Error")
      end

      if item.submenu ~= nil then
        local submenu = RageMenu:GetMenuByUUID(item.submenu)
        if submenu then
          RageMenu:Close(RageMenu.CurrentMenu)
          RageMenu:OpenMenu(submenu)
          table.insert(RageMenu.OpenedMenus, submenu)
        end
      end

      RageMenu:PlaySound("Select")
      item:Trigger("click", item)
    end
  end
end

function RageMenu.ChangeItem(self, oldItemData, newItemData)
  if not RageMenu.CurrentMenu then
    return
  end

  if GetCurrentResourceName() == "ragemenu" then
    return
  end

  for _, item in pairs(RageMenu.CurrentMenu.items) do
    if item.uuid == oldItemData.uuid then
      if item.type ~= "placeholder" then
        if item.type == "slider" then
          RageMenu:PlaySound("Slider")
        elseif item.type == "list" then
          RageMenu:PlaySound("LeftRight")
        elseif item.type == "checkbox" then
          RageMenu:PlaySound("Select")
        end

        item:Trigger("change", newItemData, oldItemData)
      end
    end
  end
end

function RageMenu.PlaySound(self, soundName)
  local sounds = {
    UpDown    = { audioName = "HUD_FRONTEND_DEFAULT_SOUNDSET", audioRef = "NAV_UP_DOWN",        loop = false },
    LeftRight = { audioName = "HUD_FRONTEND_DEFAULT_SOUNDSET", audioRef = "NAV_LEFT_RIGHT",      loop = false },
    Select    = { audioName = "HUD_FRONTEND_DEFAULT_SOUNDSET", audioRef = "SELECT",              loop = false },
    Back      = { audioName = "HUD_FRONTEND_DEFAULT_SOUNDSET", audioRef = "BACK",               loop = false },
    Error     = { audioName = "HUD_FRONTEND_DEFAULT_SOUNDSET", audioRef = "ERROR",              loop = false },
    Slider    = { audioName = "HUD_FRONTEND_DEFAULT_SOUNDSET", audioRef = "CONTINUOUS_SLIDER",  loop = true  },
  }

  local soundDef = sounds[soundName]
  if not soundDef then
    return
  end

  local isLoop    = soundDef.loop
  local audioRef  = soundDef.audioRef
  local audioName = soundDef.audioName
  local soundId   = nil   -- used for looping sounds

  if not isLoop then
    PlaySoundFrontend(-1, audioRef, audioName, true)
  elseif not soundId then
    Citizen.CreateThread(function()
      soundId = GetSoundId()
      PlaySoundFrontend(soundId, audioRef, audioName, true)
      Citizen.Wait(0.01)
      StopSound(soundId)
      ReleaseSoundId(soundId)
      soundId = nil
    end)
  end
end

function RageMenu.GetMenuByUUID(self, uuid)
  for _, menu in pairs(RageMenu.Menus) do
    if menu.uuid == uuid then
      return menu
    end
  end
end

function RageMenu.RemoveOpenedMenu(self, uuid)
  for idx, menu in pairs(RageMenu.OpenedMenus) do
    if menu.uuid == uuid then
      table.remove(RageMenu.OpenedMenus, idx)
    end
  end
end

function RageMenu.IsOpen(self)
  return RageMenu.CurrentMenu ~= nil
end

function RageMenu.GenerateUUID(self)
  local function randomHexChar(placeholder)
    local n = math.random(16) - 1   -- 0–15
    if placeholder == "x" then
      n = n + 1
    else
      n = n % 4 + 9
    end
    local hex = "0123456789abcdef"
    return hex:sub(n, n)
  end

  return ("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx"):gsub("[xy]", randomHexChar)
end

function RageMenu.CopyClipboard(self, value)
  if not value then
    return
  end
  sendNUIMessage({
    action = "copyClipboard",
    data   = { value = value },
  })
end


registerNUICallback("activeItem", function(data, cb)
  cb(true)
end)

registerNUICallback("upDownSound", function(data, cb)
  RageMenu:PlaySound("UpDown")
  cb(true)
end)

registerNUICallback("selectItem", function(data, cb)
  RageMenu:SelectItem(data.item)
  cb(true)
end)

registerNUICallback("changeItem", function(data, cb)
  RageMenu:ChangeItem(data.oldItem, data.newItem)
  cb(true)
end)

registerNUICallback("closeMenu", function(data, cb)
  RageMenu:GoBack(data)
  cb(true)
end)


RegisterNUICallback("activeItem", function(data, cb)
  local handler = RageMenu.NUICallbacks.activeItem
  if handler then
    handler(data, cb)
  end
end)

RegisterNUICallback("upDownSound", function(data, cb)
  local handler = RageMenu.NUICallbacks.upDownSound
  if handler then
    handler(data, cb)
  end
end)

RegisterNUICallback("selectItem", function(data, cb)
  local handler = RageMenu.NUICallbacks.selectItem
  if handler then
    handler(data, cb)
  end
end)

RegisterNUICallback("changeItem", function(data, cb)
  local handler = RageMenu.NUICallbacks.changeItem
  if handler then
    handler(data, cb)
  end
end)

RegisterNUICallback("closeMenu", function(data, cb)
  local handler = RageMenu.NUICallbacks.closeMenu
  if handler then
    handler(data, cb)
  end
end)

exports("NUICallback", function(callbackName, data, cb)
  if RageMenu.NUICallbacks == nil then
    print("Not found")
    return
  end

  local handler = RageMenu.NUICallbacks[callbackName]
  if handler == nil then
    print("Not found")
    return
  end

  handler(data, cb)
end)

CreateThread(function()
  while true do
    Wait(0)

    if RageMenu:IsOpen() then
      DisableAllControlActions(0)

      EnableControlAction(0, 1,  true)   -- LookLeftRight (mouse X)
      EnableControlAction(0, 2,  true)   -- LookUpDown    (mouse Y)
      EnableControlAction(0, 21, true)   -- Sprint
      EnableControlAction(0, 30, true)   -- MoveLeftRight
      EnableControlAction(0, 31, true)   -- MoveUpDown
      EnableControlAction(0, 32, true)   -- MoveUpOnly
      EnableControlAction(0, 33, true)   -- MoveDownOnly
      EnableControlAction(0, 34, true)   -- MoveLeftOnly
      EnableControlAction(0, 35, true)   -- MoveRightOnly
    end
  end
end)





