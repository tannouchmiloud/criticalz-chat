local ESX = exports['Tmxmikey'] and exports['Tmxmikey']:getSharedObject()
if not ESX then
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
end

-- ──────────────────────────────────────────────
--  windy_faction:getgroup  (used by client for
--  faction/PD chat visibility checks)
-- ──────────────────────────────────────────────
ESX.RegisterServerCallback('windy_faction:getgroup', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        cb(xPlayer.getGroup())
    else
        cb('user')
    end
end)

-- ──────────────────────────────────────────────
--  windy_faction:pdchat  (rebroadcast PD/faction
--  staff chat to clients who qualify)
-- ──────────────────────────────────────────────
RegisterNetEvent('Compton-chat:pdchat')
AddEventHandler('windy_faction:pdchat', function(title, message)
    local src = source
    TriggerClientEvent('windy_faction:pdchat', -1, title, message)
end)
