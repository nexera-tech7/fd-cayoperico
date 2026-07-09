

ZoneUtils = {}

local cachedPlayerPosition = nil   -- Cached result of GetEntityCoords(PlayerPedId())
local lastCacheFrame       = 0     -- The frame number when the cache was last updated

function ZoneUtils.GetCachedPlayerPosition()
  local currentFrame = GetFrameCount()

  if lastCacheFrame ~= currentFrame then
    cachedPlayerPosition = GetEntityCoords(PlayerPedId())
    lastCacheFrame = currentFrame
  end

  return cachedPlayerPosition
end

function ZoneUtils.DistanceSquared(vecA, vecB)
  local dx = vecA.x - vecB.x
  local dy = vecA.y - vecB.y
  local dz = vecA.z - vecB.z
  return (dx * dx) + (dy * dy) + (dz * dz)
end

function ZoneUtils.Distance2DSquared(vecA, vecB)
  local dx = vecA.x - vecB.x
  local dy = vecA.y - vecB.y
  return (dx * dx) + (dy * dy)
end

function ZoneUtils.IsWithinRadiusSquared(vecA, vecB, radiusSquared)
  local distSq = ZoneUtils.DistanceSquared(vecA, vecB)
  return radiusSquared >= distSq
end

function ZoneUtils.IsWithinRadius2DSquared(vecA, vecB, radiusSquared)
  local distSq = ZoneUtils.Distance2DSquared(vecA, vecB)
  return radiusSquared >= distSq
end

function ZoneUtils.GetClosestPosition(positions, radius)
  local playerPos    = ZoneUtils.GetCachedPlayerPosition()
  local radiusSq     = radius * radius
  local closestIndex = nil
  local closestDistSq = math.huge

  for index, pos in ipairs(positions) do
    local distSq = ZoneUtils.DistanceSquared(playerPos, pos)
    if closestDistSq > distSq and radiusSq >= distSq then
      closestDistSq = distSq
      closestIndex  = index
    end
  end

  local returnIndex    = closestIndex
  local returnDistance = nil

  if closestIndex then
    local dist = math.sqrt(closestDistSq)
    if dist then
      goto foundDistance
    end
  end

  returnDistance = nil
  ::foundDistance::
  if closestIndex then
    returnDistance = math.sqrt(closestDistSq)
  end

  return returnIndex, returnDistance
end

function ZoneUtils.IsNearAnyPosition(positions, radius)
  local playerPos = ZoneUtils.GetCachedPlayerPosition()
  local radiusSq  = radius * radius

  for _, pos in ipairs(positions) do
    local distSq = ZoneUtils.DistanceSquared(playerPos, pos)
    if radiusSq >= distSq then
      return true
    end
  end

  return false
end

function ZoneUtils.GetOptimalWaitTime(distanceSquared)
  local distance = math.sqrt(distanceSquared)

  if distance < 2 then
    return 10
  elseif distance < 10 then
    return 100
  elseif distance < 50 then
    return 500
  elseif distance < 100 then
    return 1000
  else
    return 2000
  end
end

function ZoneUtils.IsPlayerInZone(zoneCenter, zoneRadius)
  local playerPos    = ZoneUtils.GetCachedPlayerPosition()
  local distSq       = ZoneUtils.DistanceSquared(playerPos, zoneCenter)
  local distance     = math.sqrt(distSq)
  local isInZone     = zoneRadius >= distance
  return isInZone, distance
end

function ZoneUtils.IsPlayerInZone2D(zoneCenter, zoneRadius)
  local playerPos = ZoneUtils.GetCachedPlayerPosition()
  local distSq    = ZoneUtils.Distance2DSquared(playerPos, zoneCenter)
  local distance  = math.sqrt(distSq)
  local isInZone  = zoneRadius >= distance
  return isInZone, distance
end

function ZoneUtils.IsPlayerAtHeight(zoneCenter, minHeightDiff, maxHeightDiff)
  local playerPos  = ZoneUtils.GetCachedPlayerPosition()
  local zDiff      = math.abs(playerPos.z - zoneCenter.z)
  return minHeightDiff <= zDiff and maxHeightDiff >= zDiff
end

function ZoneUtils.ClearPositionCache()
  cachedPlayerPosition = nil
  lastCacheFrame       = 0
end

return ZoneUtils





