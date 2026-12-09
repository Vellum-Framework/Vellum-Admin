local mainAdminMenu = {}

local function GetPlayerCoords(pid)
    local x, y, z = GetPlayerPos(pid)

    local coords = { x, y, z }

    return coords
end


function mainAdminMenu.ShowMainMenu(pid)
    local vellumMenu = Vellum.GetAPI("Vellum-Menu")
    local mainMenu = {
        menuid = "Vellum-Admin:MainAdminMenu",
        enableCloseBtn = true,
        config = {
            title = "Vellum Admin",
            width = "25%",
            height = "40%",
            side = "left"
        },

        activepage = {
            {
                elementId = "MainHeader",
                type = "header",
                data = { value = "Main Admin Menu" }
            },
            {
                elementId = "ViewPlayerList",
                type = "button",
                data = { value = "View Player List" }
            },
            {
                elementId = "Teleport",
                type = "button",
                data = { value = "Teleport" }
            },
            {
                elementId = "CopyCoords",
                type = "button",
                data = { value = "Copy Your Coords", copyToClip = GetPlayerCoords(pid) }
            },
            {
                elementId = "TestTP",
                type = "button",
                data = { value = "TP TEST", SetPlayerPos(pid, 1267.199951171875,1110.9200439453125,25.540000915527344) }
            }
        }
    }

    vellumMenu.Create(pid, "Vellum-Admin", mainMenu)
end

return mainAdminMenu