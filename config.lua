Config        = {}
Config.Locale = 'en'

Config.Notify = 'ox' -- 'esx' / 'ox' / 'other'
Config.ServerDisconnect = false -- Set to false if you don't want the server disconnect line to show up
Config.Dice = true -- Set to false if you want to use a different /dice script
Config.Scene = false -- Set to false if you want to use a different /scene script
Config.LocalOOCCommand = false -- set to false if you want local OOC to be just typing and says: to be /s
Config.AdPrice = 250 -- The amount of money you have to pay when doing /ad or /bad
Config.AdCooldown = 900 -- Cooldown in seconds for when a player does /ad or /bad
Config.ReportCooldown = 300 -- Cooldown in seconds for when a player does /report
Config.BlacklistedWords = {
    "nigger",
    "faggot",
    "fag",
    "tranny"
}

Config.Logging = false
Config.Webhooks = {
    PM = 'DISCORD_WEBHOOK_HERE',
    CPN = 'DISCORD_WEBHOOK_HERE',
    AcceptReports = 'DISCORD_WEBHOOK_HERE',
    CK = 'DISCORD_WEBHOOK_HERE',
    AD = 'DISCORD_WEBHOOK_HERE',
}
