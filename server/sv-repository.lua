function LoadPlayer(identifier, cb)

    exports.oxmysql:single(

        "SELECT * FROM daily_rewards WHERE identifier = ?",
        { identifier },

        cb
    )

end

function CreatePlayer(identifier, cb)
    
    exports.oxmysql:insert_async(

        "INSERT INTO daily_rewards (identifier, last_claim, current_day, is_vip) VALUES (?, ?, ?, ?)",
        { identifier, 0, 0, false },

        function() if cb then cb() end end

    )

end

function SetVip(identifier, state)
    
    local stateInt = state == true and 1 or 0
    
    exports.oxmysql:update(

        "UPDATE daily_rewards SET is_vip = ? WHERE identifier = ?",

        {
            stateInt,
            identifier
        }

    )

end

function SetClaim(identifier, day)

    exports.oxmysql:update(

        [[
            UPDATE daily_rewards
            SET current_day = ?, last_claim = ?
            WHERE identifier = ?
        ]],

        {
            day,
            os.time() + Config.Cooldown,
            identifier
        }

    )

end