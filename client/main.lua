ESX = exports['Tmxmikey'] and exports['Tmxmikey']:getSharedObject()
if not ESX then
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
end

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    if ESX and ESX.PlayerData then
        ESX.PlayerData.job = job
    end
end)

local nbrDisplaying = 1
local GetGameTimer = GetGameTimer
local viewooc = true
local viewnews = true
local viewad = true
local viewbad = true
local open = false
local coordsVisible = false

RegisterCommand("ads", function(source, args)
	local Options = {}
	local adTitle
	
	lib.callback('windy_essentials:getAds', false, function(ads)
		for k, v in pairs(ads) do
			if v.type == "ad" then
				adTitle = "[Advertisement] " .. v.message
			elseif v.type == "bad" then
				adTitle = "[Business Advertisement] " .. v.message
			end

			table.insert(Options, {
				title = adTitle,
				description = "PH: " .. v.adNumber,
				readOnly = true,
				icon = 'fas fa-list-ul',
				metadata = {
					{label = v.message}
				}
			})
		end

		lib.registerContext({
			id = 'ad_menu',
			title = 'Recent Advertisements',
			canClose = true,
			options = Options
		})

		lib.showContext('ad_menu')
	end)
end)

RegisterNetEvent('DE_rpchat:lookup')
AddEventHandler('DE_rpchat:lookup', function(playerId, charname, playername)
	TriggerEvent("chat:addMessage", {
    	template = '<div style="color: rgba(175, 175, 175, 1); width: fit-content; max-width: 300%; word-break: break-word; "> (ID {0}) {1} | {2} </div>',
    	args = { playerId, charname, playername }
  	})
end)

RegisterNetEvent('windy_faction:pdchat')
AddEventHandler('windy_faction:pdchat', function(title, message)
	if not staffStream then
		ESX.TriggerServerCallback('windy_faction:getgroup', function(plyGroup)
			if (plyGroup == 'admin' or plyGroup == 'senior' or plyGroup == 'lead' or plyGroup == 'management') or (ESX.PlayerData.job.name == 'police' or ESX.PlayerData.job.name == 'ambulance' or ESX.PlayerData.job.name == 'court') then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(179, 177, 253, 1); width: fit-content; max-width: 100%; word-break: break-word;"> (( {0}: {1} )) </div>',
					args = { title, message }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_rpchat:facchat')
AddEventHandler('DE_rpchat:facchat', function(playerId, title, sName, message)
	if not staffStream then
		ESX.TriggerServerCallback('windy_faction:getgroup', function(plyGroup)
			if plyGroup == 'fm' or plyGroup == 'lead' or plyGroup == 'management' then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: #4ba4aa; width: fit-content; max-width: 100%; word-break: break-word;">* {0} ({1} - {2}): {3} </div>',
					args = { title, playerId, sName, message }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_rpchat:sendSays')
AddEventHandler('DE_rpchat:sendSays', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} says: {1} </div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 5 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} says: {1} </div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 10 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} says: {1} </div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 15 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} says: {1} </div>',
				args = { title, message }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendTo')
AddEventHandler('DE_rpchat:sendTo', function(playerId, title, playerName, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} says (to {1}): {2} </div>',
				args = { title, playerName, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 15 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} says (to {1}): {2} </div>',
				args = { title, playerName, message }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendShout')
AddEventHandler('DE_rpchat:sendShout', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} shouts: {1} </div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} shouts: {1} </div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 30 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} shouts: {1} </div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 40 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} shouts: {1} </div>',
				args = { title, message }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendLow')
AddEventHandler('DE_rpchat:sendLow', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} low: {1} </div>',
			args = { title, message }
		})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 3 then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} low: {1} </div>',
			args = { title, message }
		})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 6 then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} low: {1} </div>',
			args = { title, message }
		})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 10 then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} low: {1} </div>',
			args = { title, message }
		})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendWhisper')
AddEventHandler('DE_rpchat:sendWhisper', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} whispers: {1} </div>',
			args = { title, message }
		})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 2 then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} whispers: {1} </div>',
			args = { title, message }
		})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendCarWhisper')
AddEventHandler('DE_rpchat:sendCarWhisper', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if IsPedInAnyVehicle(sourcePed, false) then
			if target == source then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> (Car) {0} whispers: {1} </div>',
					args = { title, message }
				})
			elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 2 then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> (Car) {0} whispers: {1} </div>',
					args = { title, message }
				})
			end
		else
			Notify('error', 'You must be in a car')
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendCarOOC')
AddEventHandler('DE_rpchat:sendCarOOC', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if viewooc == true then
			if IsPedInAnyVehicle(sourcePed, false) then
				if target == source then
					TriggerEvent('chat:addMessage', {
						template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> (( {0}: {1} )) </div>',
						args = { title, message }
					})
				elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 2 then
					TriggerEvent('chat:addMessage', {
						template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word;"> (( {0}: {1} )) </div>',
						args = { title, message }
					})
				end
			else
				Notify('error', 'You must be in a car')
			end
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendMe')
AddEventHandler('DE_rpchat:sendMe', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} {1}</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} {1}</div>',
				args = { title, message }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendMy')
AddEventHandler('DE_rpchat:sendMy', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0}\'s {1}</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0}\'s {1}</div>',
				args = { title, message }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:flipcoin')
AddEventHandler('DE_rpchat:flipcoin', function(playerId, title, side)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} flips a coin and lands it on {1}</div>',
				args = { title, side }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} flips a coin and lands it on {1}</div>',
				args = { title, side }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:dice')
AddEventHandler('DE_rpchat:dice', function(playerId, title, numbers)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} throws a dice that lands on {1}</div>',
				args = { title, numbers }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(252, 245, 69, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} throws a dice that lands on {1}</div>',
				args = { title, numbers }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:serverdisconnect')
AddEventHandler('DE_rpchat:serverdisconnect', function(playerId, title, reason)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word; "> {0} has left the server. (Reason: {1})</div>',
				args = { title, reason }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 10 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word; "> {0} has left the server. (Reason: {1})</div>',
				args = { title, reason }
			})
		end
	end
end)

RegisterNetEvent("DE_rpchat:diceanim")
AddEventHandler("DE_rpchat:diceanim", function()
    RequestAnimDict('anim@mp_player_intcelebrationmale@wank')

    while not HasAnimDictLoaded('anim@mp_player_intcelebrationmale@wank') do
      	Citizen.Wait(0)
    end

    TaskPlayAnim(GetPlayerPed(-1), "anim@mp_player_intcelebrationmale@wank", "wank", 8.0, 1.0, -1, 49, 0, 0, 0, 0)
    Citizen.Wait(1500)
    ClearPedTasks(GetPlayerPed(-1))
end)

RegisterNetEvent('DE_rpchat:sendDo')
AddEventHandler('DE_rpchat:sendDo', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {1} (( {0} ))</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {1} (( {0} ))</div>',
				args = { title, message }
			})
		end
	end
end)

-- /melow handler (reduced radius /me - 10 units instead of 20)
RegisterNetEvent('DE_rpchat:sendMeLow')
AddEventHandler('DE_rpchat:sendMeLow', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} {1} [low]</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 10 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {0} {1} [low]</div>',
				args = { title, message }
			})
		end
	end
end)

-- /dolow handler (reduced radius /do - 10 units instead of 20)
RegisterNetEvent('DE_rpchat:sendDoLow')
AddEventHandler('DE_rpchat:sendDoLow', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {1} (( {0} )) [low]</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 10 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(194, 162, 218, 1); width: fit-content; max-width: 100%; word-break: break-word; ">* {1} (( {0} )) [low]</div>',
				args = { title, message }
			})
		end
	end
end)

-- /mumble handler (very low / barely audible - 3 unit radius)
RegisterNetEvent('DE_rpchat:sendMumble')
AddEventHandler('DE_rpchat:sendMumble', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(180, 180, 180, 0.7); width: fit-content; max-width: 100%; word-break: break-word; font-style: italic;">* {0} mumbles: {1}</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 3 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(180, 180, 180, 0.7); width: fit-content; max-width: 100%; word-break: break-word; font-style: italic;">* {0} mumbles: {1}</div>',
				args = { title, message }
			})
		end
	end
end)

-- /flirt handler (flirty message - pink, 15 unit radius)
RegisterNetEvent('DE_rpchat:sendFlirt')
AddEventHandler('DE_rpchat:sendFlirt', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 105, 180, 1); width: fit-content; max-width: 100%; word-break: break-word;">* {0} says flirtatiously: {1}</div>',
				args = { title, message }
			})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 15 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 105, 180, 1); width: fit-content; max-width: 100%; word-break: break-word;">* {0} says flirtatiously: {1}</div>',
				args = { title, message }
			})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendLocalOOC')
AddEventHandler('DE_rpchat:sendLocalOOC', function(playerId, title, message, color)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if viewooc == true then
			if target == source then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(175, 175, 175, 1); width: fit-content; max-width: 100%; word-break: break-word;">(( {0}: {1} ))</div>',
					args = { title, message }
				})
			elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(175, 175, 175, 1); width: fit-content; max-width: 100%; word-break: break-word;">(( {0}: {1} ))</div>',
					args = { title, message }
				})
			end
		end
	end
end)

RegisterNetEvent('DE_rpchat:changechar')
AddEventHandler('DE_rpchat:changechar', function(playerId, title)
	local source = PlayerId()
	local target = GetPlayerFromServerId(playerId)

	if target ~= -1 then
		local sourcePed, targetPed = PlayerPedId(), GetPlayerPed(target)
		local sourceCoords, targetCoords = GetEntityCoords(sourcePed), GetEntityCoords(targetPed)

		if target == source then
			TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word; "> {0} changed their character and quit this one.</div>',
			args = { title }
		})
		elseif GetDistanceBetweenCoords(sourceCoords, targetCoords, true) < 20 then
			TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word; "> {0} changed their character and quit this one.</div>',
			args = { title }
		})
		end
	end
end)

RegisterNetEvent('DE_rpchat:sendbroadcast')
AddEventHandler('DE_rpchat:sendbroadcast', function(playerId, title, message, color)
  local source = PlayerId()
  local target = GetPlayerFromServerId(playerId)

	if viewnews then
    	TriggerEvent('chat:addMessage', {
        template = '<div style="color: rgba(51, 170, 51, 1); width: fit-content; max-width: 100%; word-break: break-word;"> {0} {1}: {2} </div>',
        	args = { "[NEWS]", title, message }
    	})
	end
end)

RegisterNetEvent('DE_rpchat:sendad')
AddEventHandler('DE_rpchat:sendad', function(playerId, message, number)
  local source = PlayerId()
  local target = GetPlayerFromServerId(playerId)

	if viewad == true then
    TriggerEvent('chat:addMessage', {
      template = '<div style="color: rgba(51, 170, 51, 1); width: fit-content; max-width: 100%; word-break: break-word;"> [Advertisement] {0} [PH: {1}] </div>',
      args = { message, number }
    })
	end
end)

RegisterNetEvent('DE_rpchat:sendevent')
AddEventHandler('DE_rpchat:sendevent', function(message)
    TriggerEvent('chat:addMessage', {
      	template = '<div style="color: rgba(255, 231, 77, 1); width: fit-content; max-width: 100%; word-break: break-word;"> [Server Event] {0} </div>',
      	args = { message }
    })
end)

RegisterNetEvent('DE_rpchat:sendbad')
AddEventHandler('DE_rpchat:sendbad', function(playerId, message, number)
  local source = PlayerId()
  local target = GetPlayerFromServerId(playerId)

  	if viewbad == true then
    	TriggerEvent('chat:addMessage', {
          template = '<div style="color: rgba(248, 147, 89, 1); width: fit-content; max-width: 100%; word-break: break-word;"> [Business Advertisement] {0} [PH: {1}] </div>',
        	args = { message, number }
    	})
	end
end)

RegisterNetEvent('DE_rpchat:blindfold')
AddEventHandler('DE_rpchat:blindfold', function()
	if not open then
		open = true
		SendNUIMessage({
			action = "open"
		})
	elseif open then
		open = false
		SendNUIMessage({
			action = "close"
		})
	end
end)

if Config.Scene then
    -- Scene
    RegisterCommand('scene', function(source, args)
        local sceneText = table.concat(args, " ")
        TriggerServerEvent('3dme:sceneDisplay', sceneText)
    end)
end

RegisterCommand("coords", function()
	coordsVisible = not coordsVisible
end)

RegisterCommand('blockb', function(source, args, rawCommand)
	if viewooc == true then
		viewooc = false
		Notify('inform', 'You have blocked local OOC')
	else
		viewooc = true
		Notify('inform', 'You have unblocked local OOC')
	end
end)

RegisterCommand('tognews', function(source, args, rawCommand)
	if viewnews == true then
		viewnews = false
		Notify('error', 'You have turned news broadcasts off')
	else
		viewnews = true
		Notify('success', 'You have turned news broadcasts on')
	end
end)

RegisterCommand('togad', function(source, args, rawCommand)
	if viewad == true then
		viewad = false
    	Notify('error', 'You have turned advertisements off')
	else
		viewad = true
    	Notify('success', 'You have turned advertisements on')
	end
end)

RegisterCommand('togbad', function(source, args, rawCommand)
	if viewbad == true then
		viewbad = false
    	Notify('error', 'You have turned business advertisements off')
	else
		viewbad = true
   	 	Notify('success', 'You have turned business advertisements on')
	end
end)

RegisterCommand('address', function(source, args, rawCommand)
	local playerCoords, address  = GetEntityCoords(PlayerPedId())
	local street, cross = GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z)
	local zone = GetLabelText(GetNameOfZone(playerCoords.x, playerCoords.y, playerCoords.z))

	if cross ~= nil and cross ~= street then
		address = string.format('%s, %s, %s', GetStreetNameFromHashKey(street), GetStreetNameFromHashKey(cross), zone)
	end

	address = string.format('%s, %s', GetStreetNameFromHashKey(street), zone)

	TriggerEvent('chat:addMessage', {
		template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 100%; word-break: break-word;"> You are at {0} </div>',
		args = { address }
	})
end)

RegisterCommand('blindfold', function(source, args, rawCommand)
	TriggerEvent('DE_rpchat:blindfold')
end)

RegisterCommand('bf', function(source, args, rawCommand)
	TriggerEvent('DE_rpchat:blindfold')
end)

RegisterCommand('togmask', function(source, args, rawCommand)
	local ped = PlayerPedId()

	if ESX.PlayerData.job.name == 'police' or ESX.PlayerData.job.name == 'ambulance' or ESX.PlayerData.job.name == 'offpolice' or ESX.PlayerData.job.name == 'offambulance' then 
		Notify('error', 'You cannot do this.')
		return 
	end

	if GetPedDrawableVariation(ped, 1) ~= 0 then
		TriggerServerEvent('DE_rpchat:togglemask')
	else
		Notify('error', 'You must have on a mask in order to do this.')
	end
end)

RegisterNetEvent('3dme:sceneTriggerDisplay')
AddEventHandler('3dme:sceneTriggerDisplay', function(sceneText, source)
    local player = GetPlayerFromServerId(source)
    if player ~= -1 then
        local ped = GetPlayerPed(player)
        Utils.DisplayScene(ped, sceneText)
    end
end)

Citizen.CreateThread(function()
    while true do
		local sleepThread = 250
		
		if coordsVisible then
			sleepThread = 5

			local playerPed = PlayerPedId()
			local playerX, playerY, playerZ = table.unpack(GetEntityCoords(playerPed))
			local playerH = GetEntityHeading(playerPed)

			DrawGenericText(("~g~X~w~: %s ~g~Y~w~: %s ~g~Z~w~: %s ~g~H~w~: %s"):format(FormatCoord(playerX), FormatCoord(playerY), FormatCoord(playerZ), FormatCoord(playerH)))
		end

		Citizen.Wait(sleepThread)
	end
end)


RegisterNetEvent('3dme:shareDisplayAme', onShareDisplayAme)