local invisibility = false
staffStream = false
togAdm = false
local Reports = {}
local Tickets = {}

Citizen.CreateThread(function()
    while true do
        if #Reports > 10 then table.remove(Reports, 1) end
        Citizen.Wait(1000)
    end
end)

Citizen.CreateThread(function()
    while true do
        if #Tickets > 10 then table.remove(Tickets, 1) end
        Citizen.Wait(1000)
    end
end)

RegisterCommand('stream', function(source, args, user)
	staffStream = not staffStream

	if staffStream then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0You have enabled streamer mode, reports, tickets and staff related chats won\'t show up. </div>',
			args = {}
		})
	else
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0You have disable streamer mode, reports, tickets and staff related chats will now begin show up. </div>',
			args = {}
		})
	end
end)

RegisterCommand('ignore', function(source, args, user)
	staffStream = not staffStream

	if staffStream then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0You have enabled streamer mode, reports, tickets and staff related chats won\'t show up. </div>',
			args = {}
		})
	else
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0You have disable streamer mode, reports, tickets and staff related chats will now begin show up. </div>',
			args = {}
		})
	end
end)

RegisterCommand('staffduty', function(source, args, user)
	staffStream = not staffStream

	if staffStream then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(212, 113, 0); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0Staff chat hidden - you are now RPing. Use /staffduty again to see staff chat. </div>',
			args = {}
		})
	else
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(46, 230, 98); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0Staff chat visible - you are now on staff duty. </div>',
			args = {}
		})
	end
end)

RegisterCommand('togadm', function(source, args, user)
	togAdm = not togAdm

	if togAdm then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0You have disabled all admin command messages. </div>',
			args = {}
		})
	else
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> [ ! ] ^0You have enabled all admin command messages. </div>',
			args = {}
		})
	end
end)

RegisterNetEvent('DE_admin:sendReport')
AddEventHandler('DE_admin:sendReport', function(id, name, message)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

  	ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
		if pid == myId then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> SERVER: Your report was sent to all administrators online.</div>',
				args = {}
			})
		end
		if not staffStream then
			ESX.TriggerServerCallback('DE_admin:getOnDuty', function(adminDuty)
				if adminDuty then
					if Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
						TriggerEvent('chat:addMessage', {
							template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} {1} </div>',
							args = {"Report", name .. " (" .. id .. "): ^3" .. message }
						})
					end
				end
			end)
		end
	end)
end)

RegisterNetEvent('DE_admin:UpdateTable:Reports')
AddEventHandler('DE_admin:UpdateTable:Reports', function(id, name, message, time)
	table.insert(Reports, {id = id, name = name, message = message, time = time})
end)

RegisterNetEvent('DE_admin:UpdateTable:ReportsRemove')
AddEventHandler('DE_admin:UpdateTable:ReportsRemove', function(id)
	for k, v in pairs(Reports) do
		print(Reports[k].id, id)
		if Reports[k].id == id then
			table.remove(Reports, k)
		end
	end
end)

RegisterNetEvent('DE_admin:UpdateTable:Tickets')
AddEventHandler('DE_admin:UpdateTable:Tickets', function(id, name, message, time)
	table.insert(Tickets, {id = id, name = name, message = message, time = time})
end)

RegisterNetEvent('DE_admin:UpdateTable:TicketsRemove')
AddEventHandler('DE_admin:UpdateTable:TicketsRemove', function(id)
	for k, v in pairs(Tickets) do
		print(Tickets[k].id, id)
		if Tickets[k].id == id then
			table.remove(Tickets, k)
		end
	end
end)

RegisterNetEvent('DE_admin:prank')
AddEventHandler('DE_admin:prank', function(heading)
	local playerPed = PlayerPedId()

	SetEntityHeading(playerPed, heading)
end)

RegisterNetEvent('DE_admin:clearReports')
AddEventHandler('DE_admin:clearReports', function(name)
	Reports = {}

	ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
    	UserGroup = Group
		if pid == myId then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has cleared reports. </div>',
				args = { name }
			})
    	elseif Group == "moderator" or Group == "admin" or Group == "senior" or Group == "lead" or Group == "management" then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has cleared reports. </div>',
				args = { name }
			}) 
    	end
  	end)
end)

RegisterNetEvent('DE_admin:healMsg')
AddEventHandler('DE_admin:healMsg', function(playerId, name, targetId, targetName)
	Reports = {}

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(173, 185, 185); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has granted a heal to {1}. </div>',
					args = { name .. " (" .. playerId .. ")" , targetName .. " (" .. targetId .. ")" }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:reviveMsg')
AddEventHandler('DE_admin:reviveMsg', function(playerId, name, targetId, targetName)
	Reports = {}

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(173, 185, 185); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has granted a revive to {1}. </div>',
					args = { name .. " (" .. playerId .. ")" , targetName .. " (" .. targetId .. ")" }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:skinMsg')
AddEventHandler('DE_admin:skinMsg', function(playerId, name, targetId, targetName)
	Reports = {}

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(173, 185, 185); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has granted a skin to {1}. </div>',
					args = { name .. " (" .. playerId .. ")" , targetName .. " (" .. targetId .. ")" }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:displayReports')
AddEventHandler('DE_admin:displayReports', function()
	TriggerEvent('chat:addMessage', {
		template = '<div style="color: rgba(51, 170, 51, 1); width: fit-content; max-width: 125%; word-break: break-word; "> |___Outstanding Reports___| </div>',
		args = {}
	})
	if #Reports > 0 then
		for k, v in pairs(Reports) do
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} | Report: {1} | Pending: since {2} </div>',
				args = { Reports[k].name .. " (ID: " .. Reports[k].id .. ")", Reports[k].message, Reports[k].time }
			})
		end
	else
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 255, 255, 1); width: fit-content; max-width: 125%; word-break: break-word; "> No Outstanding Reports. </div>',
			args = {}
		})
	end
end)

RegisterNetEvent('DE_admin:displayTickets')
AddEventHandler('DE_admin:displayTickets', function()
	if #Tickets > 0 then
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> Outstanding Tickets: </div>',
			args = {}
		})
		for k, v in pairs(Tickets) do
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(51, 170, 51, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} | Ticket: {1} | Pending: since {2} </div>',
				args = { Tickets[k].name .. " (ID: " .. Tickets[k].id .. ")", Tickets[k].message, Tickets[k].time }
			})
		end
	else
		TriggerEvent('chat:addMessage', {
			template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> No Outstanding Tickets. </div>',
			args = {}
		})
	end
end)

RegisterNetEvent('DE_admin:sendHelpme')
AddEventHandler('DE_admin:sendHelpme', function(id, name, message)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

  	ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
    	UserGroup = Group
		if pid == myId then
			TriggerEvent('chat:addMessage', {
				template = '<div style="color: rgba(46, 230, 98); width: fit-content; max-width: 125%; word-break: break-word; "> Ticket successfully sent to on-duty moderators! </div>',
				args = {}
			})
		end
		if not staffStream then
			ESX.TriggerServerCallback('DE_admin:getOnDuty', function(adminDuty)
				if adminDuty then
					if Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
						TriggerEvent('chat:addMessage', {
							template = '<div style="color: rgba(46, 230, 98); width: fit-content; max-width: 125%; word-break: break-word; "> {0} {1} </div>',
							args = {"Help", name .. " (" .. id .. "): ^3" .. message }
						})
					end
				end
			end)
			if Group == "moderator" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(46, 230, 98); width: fit-content; max-width: 125%; word-break: break-word; "> {0} {1} </div>',
					args = {"Help", name .. " (" .. id .. "): ^3" .. message }
				})
			end
		end
  	end)
end)

RegisterNetEvent('DE_admin:sendStaffchat')
AddEventHandler('DE_admin:sendStaffchat', function(id, gName, name, sName, message)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	-- Define colors per role
	local roleColors = {
		['Management'] = '#fa95e5',
		['Lead Admin'] = '#e4c415',
		['Senior Admin'] = '#bf3aef',
		['Game Admin'] = '#fe922e',
		['Moderator'] = '#e14b6e'
	}
	local chatColor = roleColors[gName] or '#ffffff'

	if not staffStream then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: ' .. chatColor .. '; width: fit-content; max-width: 125%; word-break: break-word; ">Staff Chat [{0}] ({1} - {2}) {3}: {4}</div>',
					args = { gName, sName, id, name, message }
				})
			elseif Group == "moderator" or Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: ' .. chatColor .. '; width: fit-content; max-width: 125%; word-break: break-word; ">Staff Chat [{0}] ({1} - {2}) {3}: {4}</div>',
					args = { gName, sName, id, name, message }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:sendAdminChat')
AddEventHandler('DE_admin:sendAdminChat', function(id, gName, name, sName, message)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	-- Define colors per role
	local roleColors = {
		['Management'] = '#fa95e5',
		['Lead Admin'] = '#e4c415',
		['Senior Admin'] = '#bf3aef',
		['Game Admin'] = '#fe922e',
		['Moderator'] = '#e14b6e'
	}
	local chatColor = roleColors[gName] or '#ffffff'

	if not staffStream then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: ' .. chatColor .. '; width: fit-content; max-width: 125%; word-break: break-word; ">* {0} {1} ({2} - {3}): {4}</div>',
					args = { gName, name, id, sName, message }
				})
			elseif Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: ' .. chatColor .. '; width: fit-content; max-width: 125%; word-break: break-word; ">* {0} {1} ({2} - {3}): {4}</div>',
					args = { gName, name, id, sName, message }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:AcceptReportMsg')
AddEventHandler('DE_admin:AcceptReportMsg', function(id, name, targetName)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} has accepted a report from {1}.</div>',
					args = { name, targetName }
				})
    		elseif Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} has accepted a report from {1}.</div>',
					args = { name, targetName }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:AcceptRequestMsg')
AddEventHandler('DE_admin:AcceptRequestMsg', function(id, name, targetName)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} has accepted a ticket from {1}.</div>',
					args = { name, targetName }
				})
			elseif Group == "moderator" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> {0} has accepted a ticket from {1}.</div>',
					args = { name, targetName }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:DVAllMsg')
AddEventHandler('DE_admin:DVAllMsg', function(id, name)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has deleted all vehicles</div>',
					args = { name }
				})
			elseif Group == "moderator" or Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has deleted all vehicles</div>',
					args = { name }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:ClearMapMsg')
AddEventHandler('DE_admin:ClearMapMsg', function(id, name)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			UserGroup = Group
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has cleared the map</div>',
					args = { name }
				})
			elseif Group == "moderator" or Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} has cleared the map</div>',
					args = { name }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:AdminDutyOn')
AddEventHandler('DE_admin:AdminDutyOn', function(id, name)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(212, 113, 0); width: fit-content; max-width: 125%; word-break: break-word; "> You are now on admin duty! </div>',
					args = {}
				})
			elseif Group == "moderator" or Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} is now on admin duty! </div>',
					args = { name }
				})
			end
		end)
	end
end)

RegisterNetEvent('DE_admin:AdminDutyOff')
AddEventHandler('DE_admin:AdminDutyOff', function(id, name)
	local myId = PlayerId()
    local pid = GetPlayerFromServerId(id)

	if not staffStream and not togAdm then
		ESX.TriggerServerCallback('esx_chatforadmin:GetGroup', function(Group)
			if pid == myId then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> You are now off admin duty! </div>',
					args = {}
				})
			elseif Group == "moderator" or Group == "gameadmin" or Group == "senioradmin" or Group == "leadadmin" or Group == "management" then
				TriggerEvent('chat:addMessage', {
					template = '<div style="color: rgba(255, 99, 71, 1); width: fit-content; max-width: 125%; word-break: break-word; "> AdmCmd: {0} is now off admin duty! </div>',
					args = { name }
				})
			end
		end)
	end
end)

-- dv
RegisterNetEvent('DE_admin:dv')
AddEventHandler('DE_admin:dv', function()
	if IsPedSittingInAnyVehicle(PlayerPedId()) then
		local xveh = GetVehiclePedIsIn(PlayerPedId(), false)
		SetEntityAsMissionEntity(xveh, false, false)
		DeleteEntity(xveh)
	end
end)

-- freeze
RegisterNetEvent('DE_admin:freeze')
AddEventHandler('DE_admin:freeze', function()
	FreezeEntityPosition(PlayerPedId(), true)
end)

-- unfreeze
RegisterNetEvent('DE_admin:unfreeze')
AddEventHandler('DE_admin:unfreeze', function()
	FreezeEntityPosition(PlayerPedId(), false)
end)

-- slay
RegisterNetEvent('DE_admin:slay')
AddEventHandler('DE_admin:slay', function()
	ApplyDamageToPed(PlayerPedId(), 5000, false, true, true)
end)

-- invisible
RegisterNetEvent('DE_admin:toggleInvisibility')
AddEventHandler('DE_admin:toggleInvisibility', function()
	invisibility = not invisibility
	SetEntityVisible(GetPlayerPed(-1), not invisibility, 0)
	SetForcePedFootstepsTracks(invisibility) -- TODO: all players ?!

	if invisibility then
		Notify('inform', 'Invisibility activated.')
	else
		Notify('inform', 'Invisibility deactivated.')
	end
end)

-- Goto/Bring
RegisterNetEvent('DE_admin:teleportUser')
AddEventHandler('DE_admin:teleportUser', function(x, y, z)
	SetEntityCoords(PlayerPedId(), x, y, z)
	states.frozenPos = {x = x, y = y, z = z}
end)

-- dvall & clearmap
RegisterNetEvent('DE_admin:dvall')
AddEventHandler('DE_admin:dvall', function()
	for xveh in EnumerateVehicles() do
		if not IsPedAPlayer(GetPedInVehicleSeat(xveh, -1)) then 
			SetEntityAsMissionEntity(xveh, false, false)
			DeleteEntity(xveh)
		end
	end
end)

RegisterNetEvent('DE_admin:clearmap')
AddEventHandler('DE_admin:clearmap', function()
	for xveh in EnumerateVehicles() do
		SetEntityAsMissionEntity(xveh, false, false)
		DeleteEntity(xveh)
	end
	for xobj in EnumeratePickups() do
		RemovePickup(xobj)
		SetEntityAsMissionEntity(xobj, false, false)
		DeleteEntity(xobj)
	end
	for xped in EnumeratePeds() do
		if not IsPedAPlayer(xped) then	
			SetEntityAsMissionEntity(xped, false, false)
			DeleteEntity(xped)
		end
	end
	for xobj in EnumerateObjects() do
		if NetworkGetEntityOwner(xobj) ~= -1 then
			DetachEntity(xobj, true, true)
			SetEntityAsMissionEntity(xobj, false, false)
			DeleteEntity(xobj)
		end
	end
	local x, y, z = table.unpack(GetEntityCoords(PlayerPedId(), true))
	ClearAreaOfObjects(x, y, z, 300.0, 1)
	ClearAreaOfCops(x, y, z, 300.0, 1)
	ClearAreaOfPeds(x, y, z, 300.0, 1)
	ClearAreaOfProjectiles(x, y, z, 300.0, 1)
	ClearAreaOfVehicles(x, y, z, 300.0, false, false, false, false, false)
end)

entityEnumerator = {
	__gc = function(enum)
	    if enum.destructor and enum.handle then
		    enum.destructor(enum.handle)
	    end
	    enum.destructor = nil
	    enum.handle = nil
	end
}