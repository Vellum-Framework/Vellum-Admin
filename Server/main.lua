local mainMenu = require("gamemodes.Vellum-Framework.Vellum-Admin.Server.Menus.mainmenu")
local adminConfig = require("gamemodes.Vellum-Framework.Vellum-Admin.config")

Vellum.Loader.AsyncJobs.RunAsync(function()
    Vellum.Net.CreateListener("Vellum-Core:InputReciever", function(pid, payload)
        if payload == adminConfig.openMenuKey then
            local db = Vellum.Database.GetDBHandle()
            local playerInfo = Vellum.Players.GetPlayerInfo(pid)
            db:Query("SELECT * FROM players WHERE steam_id = @steamid", { steamid = playerInfo.SteamID }, function (rows, err)
                if not err then
                    if #rows > 0 then
                        if rows[1].is_admin then
                            mainMenu.ShowMainMenu(pid)
                        end
                    end
                end
            end)
        end
    end)
end)