FormatCoord = function(coord)
	if coord == nil then
		return "unknown"
	end

	return tonumber(string.format("%.2f", coord))
end

DrawGenericText = function(text)
	SetTextColour(186, 186, 186, 255)
	SetTextFont(7)
	SetTextScale(0.378, 0.378)
	SetTextWrap(0.0, 1.0)
	SetTextCentre(false)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 205)
	SetTextEntry("STRING")
	AddTextComponentString(text)
	DrawText(0.40, 0.00)
end

draw3dTextAme = function(coords, text)
    local onScreen, _x, _y = GetScreenCoordFromWorldCoord(coords.x, coords.y, coords.z)
    local camCoords = GetGameplayCamCoord()

    -- Format the text
    SetTextColour(194, 162, 218, 255)
    SetTextScale(0.40, 0.40)
    SetTextProportional(true)
    SetTextFont(4)
    SetTextDropshadow(50, 210, 210, 210, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    -- Display the text
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(_x, _y - 0.025)
end

local peds = {}

displayTextAme = function(ped, text)
    local playerPed = PlayerPedId()
    local playerPos = GetEntityCoords(playerPed)
    local targetPos = GetEntityCoords(ped)
    local dist = #(playerPos - targetPos)
    local los = HasEntityClearLosToEntity(playerPed, ped, 17)

    if dist <= 10 and los then
        local exists = peds[ped] ~= nil

        peds[ped] = {
            time = GetGameTimer() + 5000,
            text = text
        }

        if not exists then
            local display = true

            while display do
                Wait(0)
                local pos = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, 1.0)
                draw3dTextAme(pos, peds[ped].text)
                display = GetGameTimer() <= peds[ped].time
            end

            peds[ped] = nil
        end
    end
end

onShareDisplayAme = function(text, target)
    local player = GetPlayerFromServerId(target)
    if player ~= -1 or target == GetPlayerServerId(PlayerId()) then
        local ped = GetPlayerPed(player)
        --if ped ~= PlayerPedId() then
        displayTextAme(ped, text)
        --end
    end
end

local entityEnumerator = {
	__gc = function(enum)
		if enum.destructor and enum.handle then
			enum.destructor(enum.handle)
		end
	end
}

EnumerateEntities = function(initFunc, moveFunc, disposeFunc)
	return coroutine.wrap(function()
	    local iter, id = initFunc()
	    if not id or id == 0 then
	        disposeFunc(iter)
		    return
	    end  
	    local enum = {handle = iter, destructor = disposeFunc}
	    setmetatable(enum, entityEnumerator) 
	    local next = true
	    repeat
		    coroutine.yield(id)
		    next, id = moveFunc(iter)
	    until not next  
	    enum.destructor, enum.handle = nil, nil
	    disposeFunc(iter)
	end)
end

EnumerateVehicles = function()
	return EnumerateEntities(FindFirstVehicle, FindNextVehicle, EndFindVehicle)
end

EnumerateObjects = function()
	return EnumerateEntities(FindFirstObject, FindNextObject, EndFindObject)
end

EnumeratePickups = function()
	return EnumerateEntities(FindFirstPickup, FindNextPickup, EndFindPickup)
end

EnumeratePeds = function()
	return EnumerateEntities(FindFirstPed, FindNextPed, EndFindPed)
end

Notify = function(type, message)
	if Config.Notify == 'esx' then
		ESX.ShowNotification(message, type)
	elseif Config.Notify == 'ox' then
		lib.notify({type = type, description = message})
    elseif Config.Notify == 'other' then
        -- Notify stuff here
	end
end