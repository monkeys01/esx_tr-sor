ESX = exports['es_extended']:getSharedObject()

local canOpen = true

CreateThread(function()
    while true do
        local sleep = 1500
        local playerCoords = GetEntityCoords(PlayerPedId())
        local dist = #(playerCoords - Config.Tresor.coords)

        if dist < 10.0 then
            sleep = 0
            DrawMarker(2, Config.Tresor.coords.x, Config.Tresor.coords.y, Config.Tresor.coords.z + 0.2,
                0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                0.3, 0.3, 0.3,
                255, 215, 0, 150,
                false, true, 2, false, nil, nil, false)

            if dist < Config.Tresor.distance then
                ESX.ShowHelpNotification("Appuyez sur ~INPUT_CONTEXT~ pour ouvrir le coffre")

                if IsControlJustReleased(0, 38) and canOpen then
                    canOpen = false
                    TriggerServerEvent('esx_tresor:open')
                end
            end
        end

        Wait(sleep)
    end
end)

RegisterNetEvent('esx_tresor:cooldown')
AddEventHandler('esx_tresor:cooldown', function(time)
    Wait(time * 1000)
    canOpen = true
end)
