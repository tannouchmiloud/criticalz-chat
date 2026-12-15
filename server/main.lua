local ESX = exports['Tmxmikey'] and exports['Tmxmikey']:getSharedObject()
if not ESX then
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
end

MySQL.ready(function()
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS `chat_ads` (
            `id`        INT(11)      NOT NULL AUTO_INCREMENT,
            `source`    INT(11)      NOT NULL,
            `type`      VARCHAR(10)  NOT NULL DEFAULT 'ad' COMMENT 'ad | bad',
            `message`   TEXT         NOT NULL,
            `adNumber`  VARCHAR(64)  NOT NULL DEFAULT '',
            `timestamp` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
            PRIMARY KEY (`id`),
            INDEX `idx_type` (`type`),
            INDEX `idx_timestamp` (`timestamp`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ]])
end)

-- ──────────────────────────────────────────────
--  Utility: Get player character name
-- ──────────────────────────────────────────────
local function GetCharName(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        return xPlayer.getName()
    end
    return GetPlayerName(source)
end

-- ──────────────────────────────────────────────
--  Utility: Blacklist word check
-- ──────────────────────────────────────────────
local function ContainsBlacklistedWord(message)
    local lower = message:lower()
    for _, word in ipairs(Config.BlacklistedWords) do
        if lower:find(word:lower(), 1, true) then
            return true
        end
    end
    return false
end

-- ──────────────────────────────────────────────
--  Utility: Discord webhook logger
-- ──────────────────────────────────────────────
local function SendWebhook(webhookUrl, title, description, color)
    if not Config.Logging then return end
    PerformHttpRequest(webhookUrl, function(err, text, headers) end, 'POST', json.encode({
        username = "bw_chat",
        embeds = {{
            title = title,
            description = description,
            color = color or 3447003,
            timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
        }}
    }), { ['Content-Type'] = 'application/json' })
end

-- ──────────────────────────────────────────────
--  Cooldown tables
-- ──────────────────────────────────────────────
local adCooldowns    = {}
local reportCooldowns = {}

-- ──────────────────────────────────────────────
--  /say  (proximity chat - default)
-- ──────────────────────────────────────────────
RegisterNetEvent('DE_rpchat:say')
AddEventHandler('DE_rpchat:say', function(message)
    local src  = source
    local name = GetCharName(src)
    if ContainsBlacklistedWord(message) then return end
    TriggerClientEvent('DE_rpchat:sendSays', -1, src, name, message, 'white')
end)

-- ──────────────────────────────────────────────
--  /s  (says – alias for /say when LocalOOCCommand is on)
-- ──────────────────────────────────────────────
RegisterCommand('s', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendSays', -1, source, name, message, 'white')
end)

-- ──────────────────────────────────────────────
--  /shout  (loud – 40 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('shout', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendShout', -1, source, name, message, 'white')
end)

RegisterCommand('sh', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendShout', -1, source, name, message, 'white')
end)

-- ──────────────────────────────────────────────
--  /low  (low voice – 10 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('low', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendLow', -1, source, name, message, 'white')
end)

RegisterCommand('l', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendLow', -1, source, name, message, 'white')
end)

-- ──────────────────────────────────────────────
--  /whisper  /w  (2 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('whisper', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendWhisper', -1, source, name, message, 'yellow')
end)

RegisterCommand('w', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendWhisper', -1, source, name, message, 'yellow')
end)

-- ──────────────────────────────────────────────
--  /to  (speaks directly to nearby player)
-- ──────────────────────────────────────────────
RegisterCommand('to', function(source, args)
    if #args < 2 then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    table.remove(args, 1)
    local message = table.concat(args, " ")
    if ContainsBlacklistedWord(message) then return end
    local name    = GetCharName(source)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    local targetName = xTarget.getName()
    TriggerClientEvent('DE_rpchat:sendTo', -1, source, name, targetName, message, 'white')
end)

-- ──────────────────────────────────────────────
--  /carwhisper  (in-car whisper)
-- ──────────────────────────────────────────────
RegisterCommand('carwhisper', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendCarWhisper', -1, source, name, message, 'yellow')
end)

RegisterCommand('cw', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendCarWhisper', -1, source, name, message, 'yellow')
end)

-- ──────────────────────────────────────────────
--  /carooc  (in-car OOC)
-- ──────────────────────────────────────────────
RegisterCommand('carooc', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendCarOOC', -1, source, name, message, 'yellow')
end)

-- ──────────────────────────────────────────────
--  /me  (roleplay action – 20 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('me', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendMe', -1, source, name, message, 'purple')
    TriggerClientEvent('3dme:shareDisplayAme', -1, '* ' .. name .. ' ' .. message, source)
end)

-- ──────────────────────────────────────────────
--  /my  (possessive /me)
-- ──────────────────────────────────────────────
RegisterCommand('my', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendMy', -1, source, name, message, 'purple')
end)

-- ──────────────────────────────────────────────
--  /do  (describe environment – 20 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('do', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendDo', -1, source, name, message, 'purple')
end)

-- ──────────────────────────────────────────────
--  /melow  (low radius /me – 10 units)
-- ──────────────────────────────────────────────
RegisterCommand('melow', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendMeLow', -1, source, name, message, 'purple')
end)

-- ──────────────────────────────────────────────
--  /dolow  (low radius /do – 10 units)
-- ──────────────────────────────────────────────
RegisterCommand('dolow', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendDoLow', -1, source, name, message, 'purple')
end)

-- ──────────────────────────────────────────────
--  /mumble  (barely audible – 3 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('mumble', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendMumble', -1, source, name, message, 'gray')
end)

-- ──────────────────────────────────────────────
--  /flirt  (pink flirty message – 15 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('flirt', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendFlirt', -1, source, name, message, 'pink')
end)

-- ──────────────────────────────────────────────
--  /flirtwhisper  (flirty whisper to specific player – 2 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('flirtwhisper', function(source, args)
    if #args < 2 then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    table.remove(args, 1)
    local message = table.concat(args, " ")
    if ContainsBlacklistedWord(message) then return end
    local name    = GetCharName(source)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    -- Reuse whisper event with flirt color (client template shows color=pink)
    TriggerClientEvent('DE_rpchat:sendFlirt', -1, source, name, message, 'pink')
end)

-- ──────────────────────────────────────────────
--  /looc  (local OOC – 20 unit radius)
-- ──────────────────────────────────────────────
RegisterCommand('looc', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendLocalOOC', -1, source, name, message, 'gray')
end)

-- ──────────────────────────────────────────────
--  /ooc  (server-wide OOC)
-- ──────────────────────────────────────────────
RegisterCommand('ooc', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = GetCharName(source)
    TriggerClientEvent('chat:addMessage', -1, {
        template = '<div style="color: rgba(175, 175, 175, 1); width: fit-content; max-width: 300%; word-break: break-word;">[OOC] (( {0}: {1} ))</div>',
        args = { name, message }
    })
end)

-- ──────────────────────────────────────────────
--  /pm  (private message)
-- ──────────────────────────────────────────────
RegisterCommand('pm', function(source, args)
    if #args < 2 then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    table.remove(args, 1)
    local message = table.concat(args, " ")
    if ContainsBlacklistedWord(message) then return end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then
        TriggerClientEvent('chat:addMessage', source, {
            template = '<div style="color: rgba(255, 99, 71, 1);">Player not found.</div>',
            args = {}
        })
        return
    end

    local senderName = GetCharName(source)
    local targetName = xTarget.getName()

    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color: rgba(150, 206, 180, 1); width: fit-content; max-width: 300%; word-break: break-word;">[PM → {0}]: {1}</div>',
        args = { targetName, message }
    })
    TriggerClientEvent('chat:addMessage', targetId, {
        template = '<div style="color: rgba(150, 206, 180, 1); width: fit-content; max-width: 300%; word-break: break-word;">[PM ← {0}]: {1}</div>',
        args = { senderName, message }
    })

    SendWebhook(Config.Webhooks.PM,
        "Private Message",
        string.format("**%s** → **%s**: %s", senderName, targetName, message),
        3066993)
end)

-- ──────────────────────────────────────────────
--  /pma  (private message to admin)
-- ──────────────────────────────────────────────
RegisterCommand('pma', function(source, args)
    if #args < 2 then return end
    local targetId = tonumber(args[1])
    if not targetId then return end
    table.remove(args, 1)
    local message = table.concat(args, " ")

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    local senderName = GetCharName(source)
    local targetName = xTarget.getName()

    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color: rgba(255, 165, 0, 1); width: fit-content; max-width: 300%; word-break: break-word;">[PMA → {0}]: {1}</div>',
        args = { targetName, message }
    })
    TriggerClientEvent('chat:addMessage', targetId, {
        template = '<div style="color: rgba(255, 165, 0, 1); width: fit-content; max-width: 300%; word-break: break-word;">[PMA ← {0}]: {1}</div>',
        args = { senderName, message }
    })
end)

-- ──────────────────────────────────────────────
--  /news  (news broadcast – server-wide, green)
-- ──────────────────────────────────────────────
RegisterCommand('news', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_rpchat:sendbroadcast', -1, source, name, message, 'green')
end)

-- ──────────────────────────────────────────────
--  /ad  (advertisement – costs AdPrice, has cooldown)
-- ──────────────────────────────────────────────
RegisterCommand('ad', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then
        TriggerClientEvent('chat:addMessage', source, {
            template = '<div style="color: rgba(255,99,71,1);">Your advertisement contains a blacklisted word.</div>',
            args = {}
        })
        return
    end

    local now = os.time()
    if adCooldowns[source] and (now - adCooldowns[source]) < Config.AdCooldown then
        local remaining = Config.AdCooldown - (now - adCooldowns[source])
        TriggerClientEvent('chat:addMessage', source, {
            template = string.format('<div style="color:rgba(255,99,71,1);">You must wait %d seconds before posting another ad.</div>', remaining),
            args = {}
        })
        return
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    if xPlayer.getMoney() < Config.AdPrice then
        TriggerClientEvent('chat:addMessage', source, {
            template = string.format('<div style="color:rgba(255,99,71,1);">You need $%d to post an advertisement.</div>', Config.AdPrice),
            args = {}
        })
        return
    end

    xPlayer.removeMoney(Config.AdPrice)
    adCooldowns[source] = now

    local xPlayer = ESX.GetPlayerFromId(source)
    local number  = xPlayer and xPlayer.getJob().grade_label or "N/A"
    TriggerClientEvent('DE_rpchat:sendad', -1, source, message, number)

    -- Save to DB
    MySQL.Async.execute(
        'INSERT INTO chat_ads (source, type, message, adNumber, timestamp) VALUES (@source, @type, @message, @adNumber, NOW())',
        { ['@source'] = source, ['@type'] = 'ad', ['@message'] = message, ['@adNumber'] = number }
    )

    SendWebhook(Config.Webhooks.AD,
        "Advertisement Posted",
        string.format("**%s** posted an ad: %s", GetCharName(source), message),
        3066993)
end)

-- ──────────────────────────────────────────────
--  /bad  (business advertisement)
-- ──────────────────────────────────────────────
RegisterCommand('bad', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    if ContainsBlacklistedWord(message) then
        TriggerClientEvent('chat:addMessage', source, {
            template = '<div style="color: rgba(255,99,71,1);">Your advertisement contains a blacklisted word.</div>',
            args = {}
        })
        return
    end

    local now = os.time()
    if adCooldowns[source] and (now - adCooldowns[source]) < Config.AdCooldown then
        local remaining = Config.AdCooldown - (now - adCooldowns[source])
        TriggerClientEvent('chat:addMessage', source, {
            template = string.format('<div style="color:rgba(255,99,71,1);">You must wait %d seconds before posting another ad.</div>', remaining),
            args = {}
        })
        return
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    if xPlayer.getMoney() < Config.AdPrice then
        TriggerClientEvent('chat:addMessage', source, {
            template = string.format('<div style="color:rgba(255,99,71,1);">You need $%d to post a business advertisement.</div>', Config.AdPrice),
            args = {}
        })
        return
    end

    xPlayer.removeMoney(Config.AdPrice)
    adCooldowns[source] = now

    local number = xPlayer.getJob().grade_label or "N/A"
    TriggerClientEvent('DE_rpchat:sendbad', -1, source, message, number)

    MySQL.Async.execute(
        'INSERT INTO chat_ads (source, type, message, adNumber, timestamp) VALUES (@source, @type, @message, @adNumber, NOW())',
        { ['@source'] = source, ['@type'] = 'bad', ['@message'] = message, ['@adNumber'] = number }
    )

    SendWebhook(Config.Webhooks.AD,
        "Business Advertisement Posted",
        string.format("**%s** posted a business ad: %s", GetCharName(source), message),
        16744272)
end)

-- ──────────────────────────────────────────────
--  lib.callback – get recent ads
-- ──────────────────────────────────────────────
lib.callback.register('windy_essentials:getAds', function(source)
    local result = MySQL.Sync.fetchAll(
        'SELECT type, message, adNumber FROM chat_ads ORDER BY id DESC LIMIT 10',
        {}
    )
    return result or {}
end)

-- ──────────────────────────────────────────────
--  /report  (player report to admins)
-- ──────────────────────────────────────────────
RegisterCommand('report', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end

    local now = os.time()
    if reportCooldowns[source] and (now - reportCooldowns[source]) < Config.ReportCooldown then
        local remaining = Config.ReportCooldown - (now - reportCooldowns[source])
        TriggerClientEvent('chat:addMessage', source, {
            template = string.format('<div style="color:rgba(255,99,71,1);">You must wait %d seconds before reporting again.</div>', remaining),
            args = {}
        })
        return
    end

    reportCooldowns[source] = now
    local name = GetCharName(source)
    TriggerClientEvent('DE_admin:sendReport', -1, source, name, message)

    SendWebhook(Config.Webhooks.AcceptReports,
        "Player Report",
        string.format("**%s** (ID: %d): %s", name, source, message),
        16711680)
end)

-- ──────────────────────────────────────────────
--  /helpme  (player request to moderators)
-- ──────────────────────────────────────────────
RegisterCommand('helpme', function(source, args)
    local message = table.concat(args, " ")
    if message == "" then return end
    local name = GetCharName(source)
    TriggerClientEvent('DE_admin:sendHelpme', -1, source, name, message)
end)

-- ──────────────────────────────────────────────
--  /id  (check own ID)
-- ──────────────────────────────────────────────
RegisterCommand('id', function(source)
    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color: rgba(175, 175, 175, 1);">Your ID is: {0}</div>',
        args = { source }
    })
end)

-- ──────────────────────────────────────────────
--  /stime  (server time)
-- ──────────────────────────────────────────────
RegisterCommand('stime', function(source)
    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color: rgba(175, 175, 175, 1);">Server time: {0}</div>',
        args = { os.date("%H:%M:%S") }
    })
end)

-- ──────────────────────────────────────────────
--  /players  (list online players)
-- ──────────────────────────────────────────────
RegisterCommand('players', function(source)
    local list = {}
    for _, xPlayer in pairs(ESX.GetPlayers()) do
        local p = ESX.GetPlayerFromId(xPlayer)
        if p then
            table.insert(list, string.format("[%d] %s", xPlayer, p.getName()))
        end
    end
    TriggerClientEvent('chat:addMessage', source, {
        template = '<div style="color: rgba(175, 175, 175, 1);">Players online: {0}</div>',
        args = { table.concat(list, " | ") }
    })
end)

-- ──────────────────────────────────────────────
--  /flipcoin  (random coin flip)
-- ──────────────────────────────────────────────
RegisterCommand('flipcoin', function(source)
    local name = GetCharName(source)
    local side = math.random(2) == 1 and "Heads" or "Tails"
    TriggerClientEvent('DE_rpchat:flipcoin', -1, source, name, side)
end)

-- ──────────────────────────────────────────────
--  /dice  (roll a dice)
-- ──────────────────────────────────────────────
if Config.Dice then
    RegisterCommand('dice', function(source, args)
        local sides = tonumber(args[1]) or 6
        if sides < 2 then sides = 6 end
        local name   = GetCharName(source)
        local result = math.random(sides)
        TriggerClientEvent('DE_rpchat:diceanim', source)
        TriggerClientEvent('DE_rpchat:dice', -1, source, name, tostring(result) .. " (d" .. sides .. ")")
    end)
end

-- ──────────────────────────────────────────────
--  /lookup  (admin: look up a player's name)
-- ──────────────────────────────────────────────
RegisterCommand('lookup', function(source, args)
    local targetId = tonumber(args[1])
    if not targetId then return end
    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end
    local charName   = xTarget.getName()
    local playerName = GetPlayerName(targetId)
    TriggerClientEvent('DE_rpchat:lookup', source, targetId, charName, playerName)
end)

-- ──────────────────────────────────────────────
--  /togglemask  (mask name)
-- ──────────────────────────────────────────────
RegisterNetEvent('DE_rpchat:togglemask')
AddEventHandler('DE_rpchat:togglemask', function()
    local src     = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end
    -- Toggle a statebag that client/other systems can read
    local current = Player(src).state.masked or false
    Player(src).state.masked = not current
    if not current then
        TriggerClientEvent('chat:addMessage', src, {
            template = '<div style="color:rgba(175,175,175,1);">You have put on your mask. Your name is now hidden.</div>',
            args = {}
        })
    else
        TriggerClientEvent('chat:addMessage', src, {
            template = '<div style="color:rgba(175,175,175,1);">You have removed your mask.</div>',
            args = {}
        })
    end
end)

-- ──────────────────────────────────────────────
--  /cpn  (admin: change player name)
-- ──────────────────────────────────────────────
RegisterCommand('cpn', function(source, args)
    if #args < 3 then return end
    local xSrc = ESX.GetPlayerFromId(source)
    if not xSrc then return end
    local group = xSrc.getGroup()
    if group ~= 'admin' and group ~= 'senioradmin' and group ~= 'leadadmin' and group ~= 'management' then return end

    local targetId  = tonumber(args[1])
    local firstName = args[2]
    local lastName  = args[3]
    if not targetId or not firstName or not lastName then return end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    MySQL.Async.execute(
        "UPDATE users SET firstname = @fn, lastname = @ln WHERE identifier = @id",
        { ['@fn'] = firstName, ['@ln'] = lastName, ['@id'] = xTarget.identifier }
    )

    local oldName   = xTarget.getName()
    local adminName = xSrc.getName()
    TriggerClientEvent('chat:addMessage', -1, {
        template = string.format('<div style="color:rgba(175,175,175,1);">%s had their name changed to %s %s.</div>', oldName, firstName, lastName),
        args = {}
    })

    SendWebhook(Config.Webhooks.CPN,
        "Name Change",
        string.format("**%s** changed **%s**'s name to **%s %s**", adminName, oldName, firstName, lastName),
        16776960)
end)

-- ──────────────────────────────────────────────
--  /ck  (character kill – admin command)
-- ──────────────────────────────────────────────
RegisterCommand('ck', function(source, args)
    local targetId = tonumber(args[1])
    if not targetId then return end

    local xSrc = ESX.GetPlayerFromId(source)
    if not xSrc then return end
    local group = xSrc.getGroup()
    if group ~= 'admin' and group ~= 'senioradmin' and group ~= 'leadadmin' and group ~= 'management' then return end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then return end

    local targetName = xTarget.getName()
    local adminName  = xSrc.getName()

    TriggerClientEvent('chat:addMessage', -1, {
        template = '<div style="color:rgba(255,99,71,1);">[CK] {0} has been character killed by an administrator.</div>',
        args = { targetName }
    })

    SendWebhook(Config.Webhooks.CK,
        "Character Kill",
        string.format("**%s** character killed **%s**", adminName, targetName),
        16711680)
end)

-- ──────────────────────────────────────────────
--  /event  (server-wide event message – admin)
-- ──────────────────────────────────────────────
RegisterCommand('event', function(source, args)
    local xSrc = ESX.GetPlayerFromId(source)
    if not xSrc then return end
    local group = xSrc.getGroup()
    if group ~= 'admin' and group ~= 'senioradmin' and group ~= 'leadadmin' and group ~= 'management' and group ~= 'moderator' then return end

    local message = table.concat(args, " ")
    if message == "" then return end
    TriggerClientEvent('DE_rpchat:sendevent', -1, message)
end)

-- ──────────────────────────────────────────────
--  Server disconnect notification
-- ──────────────────────────────────────────────
if Config.ServerDisconnect then
    AddEventHandler('playerDropped', function(reason)
        local src  = source
        local name = GetCharName(src)
        TriggerClientEvent('DE_rpchat:serverdisconnect', -1, src, name, reason)
    end)
end

-- ──────────────────────────────────────────────
--  3D /scene  (if enabled)
-- ──────────────────────────────────────────────
RegisterNetEvent('3dme:sceneDisplay')
AddEventHandler('3dme:sceneDisplay', function(sceneText)
    local src = source
    TriggerClientEvent('3dme:sceneTriggerDisplay', -1, sceneText, src)
end)

-- ──────────────────────────────────────────────
--  ESX Callback – GetGroup (used widely by client)
-- ──────────────────────────────────────────────
ESX.RegisterServerCallback('esx_chatforadmin:GetGroup', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        cb(xPlayer.getGroup())
    else
        cb('user')
    end
end)

-- Clean up cooldowns on player drop
AddEventHandler('playerDropped', function()
    adCooldowns[source]     = nil
    reportCooldowns[source] = nil
end)
