ESX = exports['es_extended']:getSharedObject()
local cooldownPlayers = {}

RegisterNetEvent('esx_tresor:open')
AddEventHandler('esx_tresor:open', function()
    local xPlayer = ESX.GetPlayerFromId(source)
    local src = source

    if cooldownPlayers[src] then
        TriggerClientEvent('esx:showNotification', src,
            "Le coffre est vide, reviens plus tard.")
        return
    end

    -- Donne l'argent
    xPlayer.addMoney(Config.MoneyReward)

    TriggerClientEvent('esx:showNotification', src,
        "💰 Tu as trouvé $" .. Config.MoneyReward)

    -- Cooldown
    cooldownPlayers[src] = true
    TriggerClientEvent('esx_tresor:cooldown', src, Config.Cooldown)

    SetTimeout(Config.Cooldown * 1000, function()
        cooldownPlayers[src] = nil
    end)
end)
