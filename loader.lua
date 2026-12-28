local CONFIG = {
    HUB_URL = "https://raw.githubusercontent.com/SEU_USER/SEU_REPO/main/hub.lua",
    VERSION = "1.0.0",
}

local function customRequest(url)
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    return ok and res or nil
end

local function notify(msg)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Niru Loader",
            Text = msg,
            Duration = 3,
        })
    end)
    print("[Niru] " .. msg)
end

local function loadHub()
    notify("Carregando hub...")
    local src = customRequest(CONFIG.HUB_URL)
    if not src or src == "" then
        notify("Falha ao baixar o hub.")
        return
    end
    local func, err = loadstring(src)
    if not func then
        notify("Erro no hub: " .. tostring(err))
        return
    end
    local ok, runErr = pcall(func)
    if not ok then
        notify("Erro ao rodar: " .. tostring(runErr))
        return
    end
    notify("Hub carregado v" .. CONFIG.VERSION)
end

loadHub()