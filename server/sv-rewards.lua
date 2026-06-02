local function CanReceiveRewards(source, rewards)

    for _, reward in pairs(rewards) do

        local canCarry = Framework.Server.CanCarryItem(source, reward.item, reward.amount)
        if not canCarry then return false end

    end

    return true

end

function GiveRewards(source, day, isVip)

    local rewards = isVip and Config.VipRewards[day] or Config.Rewards[day]
    if not rewards then return false end

    if not CanReceiveRewards(source, rewards) then 
        
        Framework.Server.Notify(source, "Você não tem espaço suficiente para receber as recompensas.", "error")
        return false 

    end

    for _, reward in pairs(rewards) do

        local item = reward.item
        local amount = reward.amount

        Framework.Server.GiveItem(source, item, amount)

    end

    return true
    
end 