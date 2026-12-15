local ESX = exports['Tmxmikey'] and exports['Tmxmikey']:getSharedObject()
if not ESX then
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
end

-- ──────────────────────────────────────────────
--  Helper: check if caller is staff
-- ──────────────────────────────────────────────
local staffGroups = { moderator = true, gameadmin = true, senioradmin = true, leadadmin = true, management = true }

local function IsStaff(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    return staffGroups[xPlayer.getGroup()] == true
end

local function IsAdmin(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    local g = xPlayer.getGroup()
    return g == 'gameadmin' or g == 'senioradmin' or g == 'leadadmin' or g == 'management'
end

-- ──────────────────────────────────────────────
--  Admin duty tracking
-- ──────────────────────────────────────────────
local adminOnDuty = {}

ESX.RegisterServerCallback('DE_admin:getOnDuty', function(source, cb)
    cb(adminOnDuty[source] == true)
end)

RegisterCommand('adminduty', function(source)
    if not IsStaff(source) then return end
    local name = ESX.GetPlayerFromId(source).getName()
    adminOnDuty[source] = not adminOnDuty[source]
    if adminOnDuty[source] then
        TriggerClientEvent('DE_admin:AdminDutyOn', -1, source, name)
    else
        TriggerClientEvent('DE_admin:AdminDutyOff', -1, source, name)
    end
end)

AddEventHandler('playerDropped', function()
    adminOnDuty[source] = nil
end)

-- ──────────────────────────────────────────────
--  /staffchat  (staff only chat)
-- ──────────────────────────────────────────────
RegisterCommand('staffchat', function(source, args)
    if not IsStaff(source) then return end
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = ESX.GetPlayerFromId(source).getName()
    TriggerClientEvent('DE_admin:sendStaffchat', -1, source, name, message)
end)

RegisterCommand('sc', function(source, args)
    if not IsStaff(source) then return end
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = ESX.GetPlayerFromId(source).getName()
    TriggerClientEvent('DE_admin:sendStaffchat', -1, source, name, message)
end)

-- ──────────────────────────────────────────────
--  /adminchat  (admin only chat)
-- ──────────────────────────────────────────────
RegisterCommand('adminchat', function(source, args)
    if not IsAdmin(source) then return end
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = ESX.GetPlayerFromId(source).getName()
    TriggerClientEvent('DE_admin:sendAdminChat', -1, source, name, message)
end)

RegisterCommand('ac', function(source, args)
    if not IsAdmin(source) then return end
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = ESX.GetPlayerFromId(source).getName()
    TriggerClientEvent('DE_admin:sendAdminChat', -1, source, name, message)
end)

-- ──────────────────────────────────────────────
--  /facchat  (faction management chat)
-- ──────────────────────────────────────────────
RegisterCommand('facchat', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end
    local group = xPlayer.getGroup()
    if group ~= 'fm' and group ~= 'leadadmin' and group ~= 'management' then return end
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = xPlayer.getName()
    TriggerClientEvent('DE_rpchat:facchat', -1, source, name, xPlayer.getJob().label, message)
end)

-- ──────────────────────────────────────────────
--  /kick
-- ──────────────────────────────────────────────
RegisterCommand('kick', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    table.remove(args, 1)
    local reason = table.concat(args, " ")
    if reason == "" then reason = "No reason given." end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    DropPlayer(targetId, "You have been kicked: " .. reason)
    TriggerClientEvent('chat:addMessage', -1, {
        template = '<div style="color:rgba(255,99,71,1);">AdmCmd: {0} has been kicked. Reason: {1}</div>',
        args = { xTarget.getName(), reason }
    })
end)

-- ──────────────────────────────────────────────
--  /slay
-- ──────────────────────────────────────────────
RegisterCommand('slay', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end

    local xAdmin  = ESX.GetPlayerFromId(source)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    TriggerClientEvent('DE_admin:slay', targetId)
    TriggerClientEvent('chat:addMessage', -1, {
        template = '<div style="color:rgba(255,99,71,1);">AdmCmd: {0} has slain {1}.</div>',
        args = { xAdmin.getName(), xTarget.getName() }
    })
end)

-- ──────────────────────────────────────────────
--  /freeze  /unfreeze
-- ──────────────────────────────────────────────
RegisterCommand('freeze', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    TriggerClientEvent('DE_admin:freeze', targetId)
end)

RegisterCommand('unfreeze', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    TriggerClientEvent('DE_admin:unfreeze', targetId)
end)

-- ──────────────────────────────────────────────
--  /invisible
-- ──────────────────────────────────────────────
RegisterCommand('invisible', function(source)
    if not IsStaff(source) then return end
    TriggerClientEvent('DE_admin:toggleInvisibility', source)
end)

-- ──────────────────────────────────────────────
--  /goto  /bring
-- ──────────────────────────────────────────────
RegisterCommand('goto', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    local coords = xTarget.getCoords(true)
    TriggerClientEvent('DE_admin:teleportUser', source, coords.x, coords.y, coords.z + 1.0)
end)

RegisterCommand('bring', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end

    local xAdmin = ESX.GetPlayerFromId(source)
    if not xAdmin then return end

    local coords = xAdmin.getCoords(true)
    TriggerClientEvent('DE_admin:teleportUser', targetId, coords.x, coords.y, coords.z + 1.0)
end)

-- ──────────────────────────────────────────────
--  /dv  (delete own vehicle)
-- ──────────────────────────────────────────────
RegisterCommand('dv', function(source)
    TriggerClientEvent('DE_admin:dv', source)
end)

-- ──────────────────────────────────────────────
--  /dvall  (delete all unoccupied vehicles – admin)
-- ──────────────────────────────────────────────
RegisterCommand('dvall', function(source)
    if not IsStaff(source) then return end
    local xAdmin = ESX.GetPlayerFromId(source)
    TriggerClientEvent('DE_admin:dvall', -1)
    TriggerClientEvent('DE_admin:DVAllMsg', -1, source, xAdmin.getName())
end)

-- ──────────────────────────────────────────────
--  /clearmap
-- ──────────────────────────────────────────────
RegisterCommand('clearmap', function(source)
    if not IsAdmin(source) then return end
    local xAdmin = ESX.GetPlayerFromId(source)
    TriggerClientEvent('DE_admin:clearmap', -1)
    TriggerClientEvent('DE_admin:ClearMapMsg', -1, source, xAdmin.getName())
end)

-- ──────────────────────────────────────────────
--  /heal  /revive  (admin)
-- ──────────────────────────────────────────────
RegisterCommand('heal', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1]) or source
    local xTarget  = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    xTarget.setHealth(200)
    local xAdmin = ESX.GetPlayerFromId(source)
    TriggerClientEvent('DE_admin:healMsg', -1, source, xAdmin.getName(), xTarget.getName())
end)

RegisterCommand('revive', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1]) or source
    local xTarget  = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    xTarget.setHealth(200)
    local xAdmin = ESX.GetPlayerFromId(source)
    TriggerClientEvent('DE_admin:reviveMsg', -1, source, xAdmin.getName(), xTarget.getName())
end)

-- ──────────────────────────────────────────────
--  /accept report / /acceptrequest  (admin)
-- ──────────────────────────────────────────────
RegisterCommand('acceptreport', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    local xAdmin  = ESX.GetPlayerFromId(source)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    TriggerClientEvent('DE_admin:AcceptReportMsg', -1, source, xAdmin.getName(), xTarget.getName())
end)

RegisterCommand('acceptrequest', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    local xAdmin  = ESX.GetPlayerFromId(source)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    TriggerClientEvent('DE_admin:AcceptRequestMsg', -1, source, xAdmin.getName(), xTarget.getName())
end)

-- ──────────────────────────────────────────────
--  /givelicense  /removelicense  /checklicenses
-- ──────────────────────────────────────────────
RegisterCommand('givelicense', function(source, args)
    if not IsAdmin(source) then return end
    local targetId = tonumber(args[1])
    local license  = args[2]
    if not targetId or not license then return end
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    xTarget.addLicense(license)
    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color:rgba(51,170,51,1);">Gave {0} the license: {1}</div>',
        args = { xTarget.getName(), license }
    })
end)

RegisterCommand('removelicense', function(source, args)
    if not IsAdmin(source) then return end
    local targetId = tonumber(args[1])
    local license  = args[2]
    if not targetId or not license then return end
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    xTarget.removeLicense(license)
    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color:rgba(255,99,71,1);">Removed {0}\'s license: {1}</div>',
        args = { xTarget.getName(), license }
    })
end)

RegisterCommand('checklicenses', function(source, args)
    if not IsStaff(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    local licenses = xTarget.getLicenses()
    local list = {}
    for _, v in ipairs(licenses) do
        table.insert(list, v.type)
    end
    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color:rgba(175,175,175,1);">{0}\'s licenses: {1}</div>',
        args = { xTarget.getName(), table.concat(list, ", ") }
    })
end)

-- ──────────────────────────────────────────────
--  /prank  (admin prank – client handles display)
-- ──────────────────────────────────────────────
RegisterCommand('prank', function(source, args)
    if not IsAdmin(source) then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    TriggerClientEvent('DE_admin:prank', targetId)
end)
