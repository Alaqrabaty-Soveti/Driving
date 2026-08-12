local Players = game:GetService("Players")
local p = Players.LocalPlayer
local g = p:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")

task.spawn(function()
    pcall(function()
        ContentProvider:PreloadAsync({
            "rbxassetid://75093224233853",
            "rbxassetid://72437340882105"
        })
    end)
end)

local old = g:FindFirstChild("IntroQeyada")
if old then old:Destroy() end

local oldCore = game:GetService("CoreGui"):FindFirstChild("IntroQeyada")
if oldCore then oldCore:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "IntroQeyada"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 2147483647
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global

local success = pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)

if not success then
    gui.Parent = g
end

local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://120102995443063"
sound.Volume = 0.7
sound.Parent = workspace

task.spawn(function()
    repeat task.wait() until sound.IsLoaded or not sound.Parent
    if sound.Parent then
        sound.TimePosition = 9
        sound:Play()
    end
end)

local bg = Instance.new("ImageLabel")
bg.Name = "BG"
bg.Size = UDim2.new(1, 0, 1, 0)
bg.Position = UDim2.new(0, 0, 0, 0)
bg.Image = "rbxassetid://104907699047769"
bg.ScaleType = Enum.ScaleType.Crop
bg.BackgroundColor3 = Color3.new(0, 0, 0)
bg.BackgroundTransparency = 0
bg.ImageColor3 = Color3.new(1, 1, 1)
bg.ImageTransparency = 0
bg.ZIndex = 1
bg.Parent = gui

local dark = Instance.new("Frame")
dark.Name = "Overlay"
dark.Size = UDim2.new(1, 0, 1, 0)
dark.BackgroundColor3 = Color3.new(0, 0, 0)
dark.BackgroundTransparency = 1
dark.BorderSizePixel = 0
dark.ZIndex = 2
dark.Parent = gui

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(0.8, 0, 0, 60)
title.Position = UDim2.new(0, 20, 0.15, 0)
title.BackgroundTransparency = 1
title.Text = "Welcome / El Qeyada"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 32
title.TextStrokeColor3 = Color3.fromRGB(192, 192, 192)
title.TextStrokeTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextTransparency = 1
title.ZIndex = 3
title.Parent = gui

local titleGlow = Instance.new("TextLabel")
titleGlow.Name = "TitleGlow"
titleGlow.Size = UDim2.new(0.8, 0, 0, 60)
titleGlow.Position = UDim2.new(0, 20, 0.15, 0)
titleGlow.BackgroundTransparency = 1
titleGlow.Text = "Welcome / El Qeyada"
titleGlow.TextColor3 = Color3.fromRGB(192, 192, 192)
titleGlow.Font = Enum.Font.GothamBlack
titleGlow.TextSize = 32
titleGlow.TextStrokeColor3 = Color3.fromRGB(192, 192, 192)
titleGlow.TextStrokeTransparency = 1
titleGlow.TextTransparency = 1
titleGlow.TextXAlignment = Enum.TextXAlignment.Left
titleGlow.ZIndex = 2
titleGlow.Parent = gui

local outlineFrame = Instance.new("Frame")
outlineFrame.Name = "Outline"
outlineFrame.Size = UDim2.new(0, 186, 0, 61)
outlineFrame.Position = UDim2.new(0.5, -93, 0.72, 0)
outlineFrame.BackgroundColor3 = Color3.new(1, 1, 1)
outlineFrame.BackgroundTransparency = 1
outlineFrame.BorderSizePixel = 0
outlineFrame.Active = true
outlineFrame.ZIndex = 3
outlineFrame.Parent = gui

local outlineCorner = Instance.new("UICorner")
outlineCorner.CornerRadius = UDim.new(0, 12)
outlineCorner.Parent = outlineFrame

local outlineGradient = Instance.new("UIGradient")
outlineGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.5, Color3.new(0, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))
})
outlineGradient.Rotation = 90
outlineGradient.Parent = outlineFrame

local mainButton = Instance.new("TextButton")
mainButton.Name = "MainButton"
mainButton.Size = UDim2.new(1, -6, 1, -6)
mainButton.Position = UDim2.new(0, 3, 0, 3)
mainButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainButton.BorderSizePixel = 0
mainButton.ClipsDescendants = true
mainButton.Text = "READY"
mainButton.TextColor3 = Color3.new(1, 1, 1)
mainButton.Font = Enum.Font.GothamBold
mainButton.TextSize = 18
mainButton.AutoButtonColor = false
mainButton.TextTransparency = 1
mainButton.ZIndex = 3
mainButton.Parent = outlineFrame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 10)
buttonCorner.Parent = mainButton

local shine = Instance.new("Frame")
shine.Name = "Shine"
shine.Size = UDim2.new(0, 80, 2, 0)
shine.Position = UDim2.new(-1.5, 0, -0.5, 0)
shine.BackgroundColor3 = Color3.new(1, 1, 1)
shine.BorderSizePixel = 0
shine.Rotation = 30
shine.ZIndex = 3
shine.Parent = mainButton

local shineGrad = Instance.new("UIGradient")
shineGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.5),
    NumberSequenceKeypoint.new(1, 1)
})
shineGrad.Parent = shine

RunService.RenderStepped:Connect(function(dt)
    outlineGradient.Rotation = (outlineGradient.Rotation + dt * 120) % 360
end)

task.spawn(function()
    while gui and gui.Parent do
        task.wait(10)
        if not shine or not shine.Parent then break end
        shine.Position = UDim2.new(-1.5, 0, -0.5, 0)
        TweenService:Create(shine, TweenInfo.new(1.2, Enum.EasingStyle.Quint), {
            Position = UDim2.new(2.5, 0, -0.5, 0)
        }):Play()
    end
end)

for i = 1, 15 do
    local t = i / 15
    dark.BackgroundTransparency = 1 - t * 0.65
    title.TextTransparency = 1 - t
    title.TextStrokeTransparency = 1 - (t * 0.5)
    titleGlow.TextTransparency = 1 - (t * 0.4)
    outlineFrame.BackgroundTransparency = 1 - t
    mainButton.TextTransparency = 1 - t
    wait(0.02)
end

spawn(function()
    while title and title.Parent do
        for i = 0.4, 0.8, 0.02 do
            if not titleGlow then return end
            titleGlow.TextTransparency = i
            wait(0.04)
        end
        for i = 0.8, 0.4, -0.02 do
            if not titleGlow then return end
            titleGlow.TextTransparency = i
            wait(0.04)
        end
    end
end)

mainButton.MouseButton1Click:Connect(function()
    sound:Stop()
    sound:Destroy()
    
    for i = 1, 20 do
        local t = i / 20
        bg.ImageTransparency = t
        dark.BackgroundTransparency = 1 - t * 0.35
        title.TextTransparency = t
        title.TextStrokeTransparency = 1
        titleGlow.TextTransparency = 1
        outlineFrame.BackgroundTransparency = t
        mainButton.TextTransparency = t
        wait(0.035)
    end
    gui:Destroy()

    task.spawn(function()
        local redzlib = loadstring(game:HttpGet("https://pastebin.com/raw/gYvWwpQ2"))()
        local Window = redzlib:MakeWindow({
            Title = "…",
            SubTitle = "….",
            SaveFolder = "| redz lib v5.lua"
        })

        Window:AddMinimizeButton({
            Button = { Image = "rbxassetid://71104525444805", BackgroundTransparency = 0 },
            Corner = { CornerRadius = UDim.new(35, 1) },
        })

        local Tab = Window:MakeTab({"حقوق المطورين", "rbxassetid://10723434557"})
        
        Tab:AddDiscordInvite({
            "El Qeyada Community",
            "rbxassetid://71104525444805",
            "قريباً"
        })
        
        Tab:AddParagraph({"المطور", "تم تطوير هذا السكربت بواسطة فريق El Qeyada"})

        local container = Tab.Cont
        if container then
            local holder = Instance.new("Frame")
            holder.Name = "DevsHolder"
            holder.Size = UDim2.new(1, -20, 0, 160)
            holder.Position = UDim2.new(0, 10, 0, 0)
            holder.BackgroundTransparency = 1
            holder.Parent = container

            local list = Instance.new("UIListLayout")
            list.FillDirection = Enum.FillDirection.Horizontal
            list.HorizontalAlignment = Enum.HorizontalAlignment.Center
            list.VerticalAlignment = Enum.VerticalAlignment.Top
            list.Padding = UDim.new(0, 50)
            list.Parent = holder

            local function createDevCard(imageId, devName, devUser)
                local card = Instance.new("Frame")
                card.Size = UDim2.new(0, 110, 0, 155)
                card.BackgroundTransparency = 1

                local avatar = Instance.new("ImageLabel")
                avatar.Name = "Avatar"
                avatar.Size = UDim2.new(0, 85, 0, 85)
                avatar.Position = UDim2.new(0.5, -42, 0, 5)
                avatar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                avatar.Image = imageId
                avatar.BorderSizePixel = 0
                avatar.ZIndex = 2
                avatar.Parent = card

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(1, 0)
                corner.Parent = avatar

                local stroke = Instance.new("UIStroke")
                stroke.Color = Color3.fromRGB(255, 0, 0)
                stroke.Thickness = 2
                stroke.Parent = avatar

                local nameLbl = Instance.new("TextLabel")
                nameLbl.Size = UDim2.new(1, 0, 0, 24)
                nameLbl.Position = UDim2.new(0, 0, 0, 95)
                nameLbl.BackgroundTransparency = 1
                nameLbl.Text = devName
                nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                nameLbl.Font = Enum.Font.GothamBold
                nameLbl.TextSize = 15
                nameLbl.Parent = card

                local userLbl = Instance.new("TextLabel")
                userLbl.Size = UDim2.new(1, 0, 0, 20)
                userLbl.Position = UDim2.new(0, 0, 0, 120)
                userLbl.BackgroundTransparency = 1
                userLbl.Text = devUser
                userLbl.TextColor3 = Color3.fromRGB(170, 170, 170)
                userLbl.Font = Enum.Font.Gotham
                userLbl.TextSize = 13
                userLbl.Parent = card

                return card
            end

            createDevCard("rbxassetid://75093224233853", "مطور اساسي", "@sove.ti").Parent = holder
            createDevCard("rbxassetid://72437340882105", "مطور مساعد", "@immaghol6").Parent = holder
        end

        local AntiTab = Window:MakeTab({"مضادات", "rbxassetid://10734951847"})

        AntiTab:AddSection("حماية اللاعب")

        -- ==== الازرار القديمة ====
        AntiTab:AddToggle({
            Name = "مضاد 288",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Soveti./refs/heads/main/Soveti.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد 277",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/-Soveti/refs/heads/main/soveti.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد يمنع طرد وقت هاك يسوي تحديث",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Sove-ti/refs/heads/main/soveti.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد لكل مشاكل الجوال",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/soveti-/refs/heads/main/soveti.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد منع طرد البلاغات + يطرد الي يحاول يطردك",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Sovet-i/refs/heads/main/soveti.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد 404",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Marc-o/refs/heads/main/Marco.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد 266",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Marco/refs/heads/main/Marco.lua'))()
                end
            end
        })

        -- ==== أزرار ديموز الجديدة ====
        AntiTab:AddToggle({
            Name = "مضاد موت",
            Default = false,
            Callback = function(state)
                if state then
                    game.Workspace.FallenPartsDestroyHeight = 0/0
                else
                    game.Workspace.FallenPartsDestroyHeight = -500
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد جلوس V3",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/HT-LR/refs/heads/main/HTLR.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد كل مشاكل الطرد",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Dragon-/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد باند",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Drago-n/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد فلاش العمى",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Drag-on/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد رحمة",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Dra-gon/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد قلتشات",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Dr-agon/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد فلنق",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/D-ragon/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد لاق ادوات",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/-Dragon/refs/heads/main/Dragon.lua'))()
                end
            end
        })

        AntiTab:AddToggle({
            Name = "مضاد ابواب",
            Default = false,
            Callback = function(Value)
                if Value then
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Drago/refs/heads/main/Drago.lua'))()
                end
            end
        })

        AntiTab:AddParagraph({"نتمني لكم افضل تجربه وحمايه", ""})

        local OfflineTab = Window:MakeTab({"باتش صمله بدون نت", "rbxassetid://10709761889"})

        OfflineTab:AddButton({
            "باتش صمله بدون نت",
            function()
                loadstring(game:HttpGet('https://pastebin.com/raw/aqVW6ChW'))()
            end
        })

        -- ===== تاب متنوعات =====
        local MiscTab = Window:MakeTab({"متنوعات", "rbxassetid://10723407332"})

        MiscTab:AddSection("سكربتات متنوعه")

        MiscTab:AddButton({
            "NEOX AFK",
            function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/Sov.eti/refs/heads/main/soveti.lua'))()
            end
        })

        MiscTab:AddButton({
            "Green AFK",
            function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/So.veti/refs/heads/main/Soveti.lua'))()
            end
        })

        MiscTab:AddButton({
            "Eyes AFK",
            function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/S.oveti/refs/heads/main/soveti.lua'))()
            end
        })

        MiscTab:AddButton({
            "تتبع",
            function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/HTLR-/refs/heads/main/HTLR.lua'))()
            end
        })

        MiscTab:AddButton({
            "تتبع 2",
            function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Alaqrabaty-Soveti/HTL-R/refs/heads/main/HTLR.lua'))()
            end
        })
    end)
end)

mainButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        TweenService:Create(outlineFrame, TweenInfo.new(0.15), {
            Size = UDim2.new(0, 176, 0, 56)
        }):Play()
    end
end)

mainButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        TweenService:Create(outlineFrame, TweenInfo.new(0.15), {
            Size = UDim2.new(0, 186, 0, 61)
        }):Play()
    end
end)
