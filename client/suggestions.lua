TriggerEvent('chat:addSuggestion', '/slay', 'Slay a player.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/bring', 'Bring a player.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/goto', 'Goto a player.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/report', 'Send report to admins.', {{ name = 'info', help = 'Report information.'}})
TriggerEvent('chat:addSuggestion', '/helpme', 'Send request to moderators.', {{ name = 'info', help = 'Request information.'}})
TriggerEvent('chat:addSuggestion', '/dv', 'Delete a vehicle.')
TriggerEvent('chat:addSuggestion', '/dvall', 'Delete all vehicles.')
TriggerEvent('chat:addSuggestion', '/clearmap', 'Clear the map.')
TriggerEvent('chat:addSuggestion', '/freeze', 'Freeze a player.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/unfreeze', 'Unfreeze a player.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/ck', 'Character kill a character.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/kick', 'Kick a player.', {{ name = 'id', help = 'Player ID.'}, { name = 'reason', help = 'Kick reason.'}})
TriggerEvent('chat:addSuggestion', '/givelicense', 'Give a player a license.', {{ name = 'id', help = 'Player ID.'}, { name = 'license', help = 'License name.'}})
TriggerEvent('chat:addSuggestion', '/removelicense', 'Remove a license from a player.', {{ name = 'id', help = 'Player ID.'}, { name = 'license', help = 'License name.'}})
TriggerEvent('chat:addSuggestion', '/checklicenses', 'Check a players licenses.', {{ name = 'id', help = 'Player ID.'}})
TriggerEvent('chat:addSuggestion', '/invisible', 'Go invisible.')
TriggerEvent('chat:addSuggestion', '/cpn', 'Change a player\'s name.', {{ name = 'id', help = 'Player ID.'}, { name = 'firstname', help = 'First name.'}, { name = 'lastname', help = 'Last name.'}})
TriggerEvent('chat:addSuggestion', '/flipcoin', 'Flip a coin.')
TriggerEvent('chat:addSuggestion', '/dice', 'Shoot some dice.')
TriggerEvent('chat:addSuggestion', '/address', 'Check your location.')
TriggerEvent('chat:addSuggestion', '/tognews', 'Toggle news broadcasts.')
TriggerEvent('chat:addSuggestion', '/togad', 'Toggle advertisements.')
TriggerEvent('chat:addSuggestion', '/togbad', 'Toggle business advertisements.')
TriggerEvent('chat:addSuggestion', '/address', 'Check your location.')
TriggerEvent('chat:addSuggestion', '/nb', 'Get help navigating to different businesses in the city.')
TriggerEvent('chat:addSuggestion', '/news', 'Broadcast the news.', {{ name="text", help="The story that you want to broadcast."}})
TriggerEvent('chat:addSuggestion', '/ad', 'Post an advertisement.', {{ name="text", help="What you want the advertisement to say."}})
TriggerEvent('chat:addSuggestion', '/bad', 'Post a business advertisement.', {{ name="text", help="What you want the advertisement to say."}})
TriggerEvent('chat:addSuggestion', '/pm', 'Private Message a player.', {{ name="id", help="ID of the player." }, { name="text", help="What you want to say." }})
TriggerEvent('chat:addSuggestion', '/pma', 'Private Message a admin.', {{ name="id", help="ID of the admin." }, { name="text", help="What you want to say." }})
TriggerEvent('chat:addSuggestion', '/w', 'Whisper to a player.', {{ name="playerId", help="ID of the player you want to whisper to." }, { name="Message", help="What you want to say." }})
TriggerEvent('chat:addSuggestion', '/whisper', 'Whisper to a player.', {{ name="playerId", help="ID of the player you want to whisper to." }, { name="Message", help="What you want to say." }})
TriggerEvent('chat:addSuggestion', '/to', 'Speak directly to a player.', {{ name="playerId", help="ID of the player you want to speak directly to." }, { name="Message", help="What you want to say." }})
TriggerEvent('chat:addSuggestion', '/id', 'Check your ID.')
TriggerEvent('chat:addSuggestion', '/stime', 'Check server time.')
TriggerEvent('chat:addSuggestion', '/players', 'See all players.')
TriggerEvent('chat:addSuggestion', '/melow', 'Low radius /me action.', {{ name="message", help="The action you want to perform." }})
TriggerEvent('chat:addSuggestion', '/dolow', 'Low radius /do action.', {{ name="message", help="Describe the environment/scenario." }})
TriggerEvent('chat:addSuggestion', '/mumble', 'Barely audible speech.', {{ name="message", help="What you want to mumble." }})
TriggerEvent('chat:addSuggestion', '/flirt', 'Say something flirtatiously.', {{ name="message", help="Your flirty message." }})
TriggerEvent('chat:addSuggestion', '/flirtwhisper', 'Whisper something flirty to a player.', {{ name="id", help="Player ID." }, { name="message", help="Your flirty whisper." }})

TriggerEvent('chat:addSuggestion', '/giveitem', 'Give an item to a player or yourself.', {
    { name = 'id', help = 'Player ID or me' },
    { name = 'item', help = 'Item name (e.g. bread, water, weapon_pistol)' },
    { name = 'quantite', help = 'Quantity (e.g. 1, 5, 10 - optional)' }
})
TriggerEvent('chat:addSuggestion', '/give', 'Give an item to a player or yourself.', {
    { name = 'id', help = 'Player ID or me' },
    { name = 'item', help = 'Item name (e.g. bread, water, weapon_pistol)' },
    { name = 'quantite', help = 'Quantity (e.g. 1, 5, 10 - optional)' }
})
TriggerEvent('chat:addSuggestion', '/giveweapon', 'Give a weapon to a player or yourself.', {
    { name = 'id', help = 'Player ID or me' },
    { name = 'item', help = 'Weapon name (e.g. weapon_pistol)' },
    { name = 'quantite', help = 'Ammo count (optional)' }
})
TriggerEvent('chat:addSuggestion', '/givemoney', 'Give money to a player or yourself.', {
    { name = 'id', help = 'Player ID or me' },
    { name = 'compte', help = 'Account type (money, bank, black_money)' },
    { name = 'quantite', help = 'Amount of money' }
})
TriggerEvent('chat:addSuggestion', '/job', 'Display your current job and grade.', {})
TriggerEvent('chat:addSuggestion', '/relog', 'Log out and return to the character selection screen.', {})