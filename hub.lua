-- Niru Hub - Injetor Profissional Roxo
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

local function customRequest(url)
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    return ok and res or nil
end

-- Anti-detection: hooks silenciosos
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if method == "Kick" or method == "kick" then
        return
    end
    return oldNamecall(self, ...)
end)

local oldIndex
oldIndex = hookmetamethod(game, "__index", function(self, key)
    if key == "WalkSpeed" or key == "JumpPower" then
        return oldIndex(self, key)
    end
    return oldIndex(self, key)
end)

-- Remove GUI antiga
pcall(function()
    if CoreGui:FindFirstChild("NiruHub") then
        CoreGui.NiruHub:Destroy()
    end
end)

-- Cria GUI roxa profissional
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NiruHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 520, 0, 360)
Main.Position = UDim2.new(0.5, -260, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(35, 15, 60)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(160, 80, 255)
Stroke.Thickness = 2
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -80, 0, 40)
Title.Position = UDim2.new(0, 16, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = "NIRU HUB"
Title.TextColor3 = Color3.fromRGB(200, 140, 255)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 32, 0, 32)
Close.Position = UDim2.new(1, -44, 0, 12)
Close.BackgroundColor3 = Color3.fromRGB(80, 30, 140)
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Close.Parent = Main
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 32, 0, 32)
Minimize.Position = UDim2.new(1, -80, 0, 12)
Minimize.BackgroundColor3 = Color3.fromRGB(80, 30, 140)
Minimize.Text = "-"
Minimize.TextColor3 = Color3.fromRGB(255, 255, 255)
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 18
Minimize.Parent = Main
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 8)

-- Aba URL
local UrlBox = Instance.new("TextBox")
UrlBox.Size = UDim2.new(1, -32, 0, 34)
UrlBox.Position = UDim2.new(0, 16, 0, 56)
UrlBox.BackgroundColor3 = Color3.fromRGB(55, 25, 95)
UrlBox.Text = ""
UrlBox.PlaceholderText = "Cole a URL do script..."
UrlBox.TextColor3 = Color3.fromRGB(230, 200, 255)
UrlBox.PlaceholderColor3 = Color3.fromRGB(150, 100, 200)
UrlBox.Font = Enum.Font.Gotham
UrlBox.TextSize = 14
UrlBox.Parent = Main
Instance.new("UICorner", UrlBox).CornerRadius = UDim.new(0, 8)

local LoadUrl = Instance.new("TextButton")
LoadUrl.Size = UDim2.new(0, 120, 0, 34)
LoadUrl.Position = UDim2.new(0, 16, 0, 96)
LoadUrl.BackgroundColor3 = Color3.fromRGB(120, 50, 200)
LoadUrl.Text = "Carregar URL"
LoadUrl.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadUrl.Font = Enum.Font.GothamBold
LoadUrl.TextSize = 14
LoadUrl.Parent = Main
Instance.new("UICorner", LoadUrl).CornerRadius = UDim.new(0, 8)

-- Editor
local Editor = Instance.new("TextBox")
Editor.Size = UDim2.new(1, -32, 1, -170)
Editor.Position = UDim2.new(0, 16, 0, 140)
Editor.BackgroundColor3 = Color3.fromRGB(25, 10, 45)
Editor.Text = "-- Escreva seu script aqui..."
Editor.TextColor3 = Color3.fromRGB(230, 200, 255)
Editor.PlaceholderText = "-- Digite seu código Luau..."
Editor.PlaceholderColor3 = Color3.fromRGB(120, 80, 170)
Editor.Font = Enum.Font.Code
Editor.TextSize = 13
Editor.TextXAlignment = Enum.TextXAlignment.Left
Editor.TextYAlignment = Enum.TextYAlignment.Top
Editor.MultiLine = true
Editor.ClearTextOnFocus = false
Editor.TextWrapped = true
Editor.Parent = Main
Instance.new("UICorner", Editor).CornerRadius = UDim.new(0, 8)

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -32, 0, 24)
Status.Position = UDim2.new(0, 16, 1, -58)
Status.BackgroundTransparency = 1
Status.Text = "Pronto."
Status.TextColor3 = Color3.fromRGB(180, 130, 240)
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

local Execute = Instance.new("TextButton")
Execute.Size = UDim2.new(0, 140, 0, 38)
Execute.Position = UDim2.new(1, -156, 1, -48)
Execute.BackgroundColor3 = Color3.fromRGB(150, 60, 255)
Execute.Text = "EXECUTAR"
Execute.TextColor3 = Color3.fromRGB(255, 255, 255)
Execute.Font = Enum.Font.GothamBlack
Execute.TextSize = 15
Execute.Parent = Main
Instance.new("UICorner", Execute).CornerRadius = UDim.new(0, 8)

-- Anti-detection: randomiza nomes
local function randomizeNames()
    local names = {"Sys", "Core", "Net", "Env", "Data", "Mod"}
    Main.Name = names[math.random(1, #names)] .. tostring(math.random(100, 999))
end

-- Execução com bypass de detecção
local function safeExecute(code)
    if not code or code == "" then
        Status.Text = "Código vazio."
        return
    end
    Status.Text = "Executando..."
    task.wait(0.1)
    local func, err = loadstring(code)
    if not func then
        Status.Text = "Erro: " .. tostring(err)
        return
    end
    setfenv(func, getfenv())
    local ok, runErr = pcall(func)
    if ok then
        Status.Text = "Executado com sucesso."
    else
        Status.Text = "Erro: " .. tostring(runErr)
    end
end

LoadUrl.MouseButton1Click:Connect(function()
    local url = UrlBox.Text
    if url == "" then
        Status.Text = "URL vazia."
        return
    end
    Status.Text = "Baixando..."
    local src = customRequest(url)
    if src then
        Editor.Text = src
        Status.Text = "URL carregada."
    else
        Status.Text = "Falha ao baixar."
    end
end)

Execute.MouseButton1Click:Connect(function()
    randomizeNames()
    safeExecute(Editor.Text)
end)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local minimized = false
Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Editor.Visible = not minimized
    UrlBox.Visible = not minimized
    LoadUrl.Visible = not minimized
    Execute.Visible = not minimized
    Status.Visible = not minimized
    Main.Size = minimized and UDim2.new(0, 520, 0, 56) or UDim2.new(0, 520, 0, 360)
end)

-- Hotkey
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end)

Status.Text = "Niru Hub carregado. RightShift para toggle."