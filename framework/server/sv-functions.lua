function Framework.Server.Notify(playerId, message, type, time)

    type = type or "info"
    time = time or 3000

    if Config.Notify == "ox_lib" then
        TriggerClientEvent('ox_lib:notify', playerId, { title = "NAÇÃO ROLEPLAY", type = type, description = message, duration = time })
    elseif Config.Notify == "esx_notify" then
        TriggerClientEvent('esx:showNotification', playerId, message, type, time)
    end

end

function Framework.Server.GiveItem(playerId, item, amount)

    if Config.Inventory == "ox_inventory" then
        
        if exports.ox_inventory:CanCarryItem(playerId, item, amount) then

            exports.ox_inventory:AddItem(playerId, item, amount)
            return true
            
        else

            Framework.Server.Notify(playerId, "O teu inventario esta cheio.", "error")
            return false

        end

    end

    return false

end

function Framework.Server.CanCarryItem(playerId, item, amount)

    if Config.Inventory == "ox_inventory" then
        return exports.ox_inventory:CanCarryItem(playerId, item, amount)
    end

    return false
    
end