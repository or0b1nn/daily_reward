lib.addCommand(Config.GiveVipCommand, {

    help = "Setar daily VIP para um jogador",
    restricted = Config.GiveVipPermission,

    params = {

        { name = "license", type = "string" },
        { name = "state", type = "boolean" }

    }

}, function(source, args) 

    local license = args.license
    if not license then return end

    local state = tostring(args.state):lower() == "true"
    if state == nil then return end

    LoadPlayer(license,

        function(data)

            if not data then CreatePlayer(license) end
            SetVip(license, state)

        end
    )

end)

lib.addCommand(Config.Command, {

    help = "Resgatar recompensa diária",
    params = {}

}, function(source, args)

    local license = GetPlayerIdentifier(source, 1):gsub("license:", "")
    if not license then return end

    LoadPlayer(license, function(data)

        if not data then

            CreatePlayer(license)

            Wait(500)

            local day = 1
            local isVip = 0

            if GiveRewards(source, tostring(day), isVip) then

                SetClaim(license, day)
                Framework.Server.Notify(source, ("Resgataste a recompensa do dia %s!"):format(day), "success")

            end

            return

        end

        local currentTime = os.time()

        if data.last_claim > currentTime then

            local remaining = data.last_claim - currentTime

            local hours = math.floor(remaining / 3600)
            local minutes = math.floor((remaining % 3600) / 60)
            local seconds = remaining % 60

            Framework.Server.Notify(source,
                (
                    "Tens que esperar %02dh %02dm %02ds para resgatar novamente."
                ):format(
                    hours,
                    minutes,
                    seconds
                ), "error"
            )

            return  

        end

        local day = (data.current_day or 0) + 1
        if day > Config.MaxDay then day = 1 end

        local isVip = data.is_vip == 1

        if GiveRewards(source, tostring(day), isVip) then

            SetClaim(license, day)
            Framework.Server.Notify(source, ("Resgataste a recompensa do dia %s!"):format(day), "success")

        end

    end)

end)