-- =========================================================================
--  MM2 ULTIMATE GOD MODE - LE PLUS GROS SCRIPT MM2 (Rayfield UI)
--  Remplace tout le contenu de ton fichier menu.lua par ce code.
-- =========================================================================

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer

local win = Rayfield:CreateWindow({
    Name = "MM2 ULTIMATE GOD MODE",
    LoadingTitle = "Initialisation...",
    LoadingSubtitle = "Le plus gros menu MM2",
    ConfigurationSaving = {Enabled = false},
    KeySystem = false
})

local function getChar() return LP.Character or LP.CharacterAdded:Wait() end
local function getHRP() local c = getChar(); return c and c:FindFirstChild("HumanoidRootPart") end
local function getHum() local c = getChar(); return c and c:FindFirstChildOfClass("Humanoid") end

local State = {
    WalkSpeed = 16, JumpPower = 50, Noclip = false, InfJump = false,
    ESP_Sheriff = false, ESP_Murder = false, ESP_Items = false, ESP_Coins = false,
    AutoFarm = false, AutoCollect = false, Fly = false, FlySpeed = 50,
    SpinBot = false, Aimbot = false, KillAura = false, Hitbox = false,
    FullBright = false, AntiAFK = false, AutoDrop = false, AutoShoot = false,
    AutoWin = false, GodMode = false, AutoDodge = false, TPAll = false
}

-- ================= [ 1. VISUELS & ESP ] =================
local tVisu = win:CreateTab("Visuels & ESP", 4483362458)

tVisu:CreateSection("ESP Joueurs")
tVisu:CreateToggle({Name = "ESP Sheriff (Bleu)", CurrentValue = false, Flag = "espSheriff", Callback = function(v)
    State.ESP_Sheriff = v
    if not v then for _, p in pairs(Players:GetPlayers()) do if p.Character then local h = p.Character:FindFirstChild("ESP_Sheriff") if h then h:Destroy() end end end end
end})

tVisu:CreateToggle({Name = "ESP Murderer (Rouge)", CurrentValue = false, Flag = "espMurder", Callback = function(v)
    State.ESP_Murder = v
    if not v then for _, p in pairs(Players:GetPlayers()) do if p.Character then local h = p.Character:FindFirstChild("ESP_Murder") if h then h:Destroy() end end end end
end})

tVisu:CreateToggle({Name = "ESP Innocents (Vert)", CurrentValue = false, Flag = "espInnocent", Callback = function(v)
    State.ESP_Innocent = v
    if not v then for _, p in pairs(Players:GetPlayers()) do if p.Character then local h = p.Character:FindFirstChild("ESP_Innocent") if h then h:Destroy() end end end end
end})

task.spawn(function()
    while task.wait(0.5) do
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local char = p.Character
                local bp = p:FindFirstChild("Backpack")
                local hasGun = char:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun"))
                local hasKnife = char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
                
                if State.ESP_Sheriff and hasGun and not char:FindFirstChild("ESP_Sheriff") then
                    local hl = Instance.new("Highlight", char); hl.Name = "ESP_Sheriff"; hl.FillColor = Color3.new(0, 0.5, 1); hl.OutlineColor = Color3.new(0, 0.5, 1); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                elseif State.ESP_Murder and hasKnife and not char:FindFirstChild("ESP_Murder") then
                    local hl = Instance.new("Highlight", char); hl.Name = "ESP_Murder"; hl.FillColor = Color3.new(1, 0, 0); hl.OutlineColor = Color3.new(1, 0, 0); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                elseif State.ESP_Innocent and not hasGun and not hasKnife and not char:FindFirstChild("ESP_Innocent") then
                    local hl = Instance.new("Highlight", char); hl.Name = "ESP_Innocent"; hl.FillColor = Color3.new(0, 1, 0); hl.OutlineColor = Color3.new(0, 1, 0); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                end
            end
        end
    end
end)

tVisu:CreateSection("ESP Objets")
tVisu:CreateToggle({Name = "ESP Armes au sol", CurrentValue = false, Flag = "espWeapons", Callback = function(v)
    State.ESP_Items = v
    task.spawn(function()
        while State.ESP_Items do
            task.wait(1)
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj:FindFirstChild("Handle") and not obj:FindFirstChild("ESP_Tool") then
                    local hl = Instance.new("Highlight", obj); hl.Name = "ESP_Tool"; hl.FillColor = Color3.new(1, 1, 0); hl.OutlineColor = Color3.new(1, 1, 0)
                end
            end
        end
        for _, obj in pairs(Workspace:GetDescendants()) do if obj:FindFirstChild("ESP_Tool") then obj.ESP_Tool:Destroy() end end
    end)
end})

tVisu:CreateToggle({Name = "ESP Coins", CurrentValue = false, Flag = "espCoins", Callback = function(v)
    State.ESP_Coins = v
    task.spawn(function()
        while State.ESP_Coins do
            task.wait(1)
            for _, obj in pairs(Workspace:GetDescendants()) do
                if (obj.Name == "Coin" or obj.Name == "CoinBag") and obj:IsA("BasePart") and not obj:FindFirstChild("ESP_Coin") then
                    local hl = Instance.new("Highlight", obj); hl.Name = "ESP_Coin"; hl.FillColor = Color3.new(1, 0.8, 0); hl.OutlineColor = Color3.new(1, 0.8, 0)
                end
            end
        end
        for _, obj in pairs(Workspace:GetDescendants()) do if obj:FindFirstChild("ESP_Coin") then obj.ESP_Coin:Destroy() end end
    end)
end})

tVisu:CreateSection("Ambiance")
tVisu:CreateToggle({Name = "FullBright (Vision nocturne)", CurrentValue = false, Flag = "fullbright", Callback = function(v)
    State.FullBright = v
    if v then Lighting.Brightness = 3; Lighting.ClockTime = 14; Lighting.GlobalShadows = false; Lighting.FogEnd = 100000
    else Lighting.Brightness = 1; Lighting.GlobalShadows = true end
end})

tVisu:CreateButton({Name = "Retirer la pluie/neige (Clear Weather)", Callback = function()
    for _, v in pairs(Lighting:GetChildren()) do if v:IsA("Sky") or v:IsA("Atmosphere") then v:Destroy() end end
    Lighting.FogEnd = 100000
end})

-- ================= [ 2. TÉLÉPORTATION ] =================
local tTP = win:CreateTab("Téléportation", 4483362458)
local function TPToRole(roleName)
    local hrp = getHRP(); if not hrp then return end
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP then
            local char = p.Character; local bp = p:FindFirstChild("Backpack")
            if char and char:FindFirstChild("HumanoidRootPart") then
                if roleName == "Sheriff" and (char:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun"))) then
                    hrp.CFrame = char.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3); break
                elseif roleName == "Murder" and (char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))) then
                    hrp.CFrame = char.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3); break
                end
            end
        end
    end
end

tTP:CreateButton({Name = "TP vers Sheriff", Callback = function() TPToRole("Sheriff") end})
tTP:CreateButton({Name = "TP vers Murderer", Callback = function() TPToRole("Murder") end})
tTP:CreateButton({Name = "TP vers un Coin", Callback = function()
    local hrp = getHRP(); if not hrp then return end
    for _, obj in pairs(Workspace:GetDescendants()) do if obj.Name == "Coin" and obj:IsA("BasePart") then hrp.CFrame = obj.CFrame + Vector3.new(0, 3, 0); break end end
end})
tTP:CreateButton({Name = "TP vers une arme au sol", Callback = function()
    local hrp = getHRP(); if not hrp then return end
    for _, obj in pairs(Workspace:GetDescendants()) do if obj:IsA("Tool") and obj:FindFirstChild("Handle") then hrp.CFrame = obj.Handle.CFrame + Vector3.new(0, 3, 0); break end end
end})
tTP:CreateButton({Name = "TP au Spawn", Callback = function()
    local spawn = Workspace:FindFirstChildOfClass("SpawnLocation"); local hrp = getHRP()
    if spawn and hrp then hrp.CFrame = spawn.CFrame + Vector3.new(0, 3, 0) end
end})
tTP:CreateButton({Name = "TP dans le vide (Tomber)", Callback = function()
    local hrp = getHRP(); if hrp then hrp.CFrame = hrp.CFrame + Vector3.new(0, -500, 0) end
end})

-- ================= [ 3. COMBAT & FLING ] =================
local tCombat = win:CreateTab("Combat & Fling", 4483362458)
local function flingTarget(targetChar)
    local myHrp = getHRP(); if not myHrp or not targetChar then return end
    local targetHrp = targetChar:FindFirstChild("HumanoidRootPart"); if not targetHrp then return end
    task.spawn(function()
        for i = 1, 20 do
            if myHrp and targetHrp and myHrp.Parent and targetHrp.Parent then
                myHrp.CFrame = targetHrp.CFrame
                myHrp.Velocity = Vector3.new(math.random(-9999, 9999), math.random(5000, 9999), math.random(-9999, 9999))
                targetHrp.Velocity = Vector3.new(math.random(-9999, 9999), math.random(5000, 9999), math.random(-9999, 9999))
                task.wait(0.1)
            end
        end
    end)
end

tCombat:CreateButton({Name = "Fling Sheriff", Callback = function()
    for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character then local bp = p:FindFirstChild("Backpack") if p.Character:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun")) then flingTarget(p.Character); break end end end
end})
tCombat:CreateButton({Name = "Fling Murder", Callback = function()
    for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character then local bp = p:FindFirstChild("Backpack") if p.Character:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife")) then flingTarget(p.Character); break end end end
end})
tCombat:CreateButton({Name = "Fling TOUT LE MONDE", Callback = function()
    for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character then flingTarget(p.Character) end end
end})

tCombat:CreateToggle({Name = "Kill Aura (Tue à proximité)", CurrentValue = false, Flag = "killaura", Callback = function(v)
    State.KillAura = v
    task.spawn(function()
        while State.KillAura do
            task.wait(0.1)
            local hrp = getHRP(); if not hrp then continue end
            local bp = LP:FindFirstChild("Backpack")
            local knife = (bp and bp:FindFirstChild("Knife")) or getChar():FindFirstChild("Knife")
            if knife then
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        if (p.Character.HumanoidRootPart.Position - hrp.Position).Magnitude < 15 then
                            pcall(function() knife.Parent = getChar(); knife:Activate() end)
                        end
                    end
                end
            end
        end
    end)
end})

tCombat:CreateToggle({Name = "Hitbox Expander (Facilite le kill)", CurrentValue = false, Flag = "hitbox", Callback = function(v)
    State.Hitbox = v
    task.spawn(function()
        while State.Hitbox do
            task.wait(0.5)
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and hrp.Size == Vector3.new(2, 2, 1) then hrp.Size = Vector3.new(20, 20, 20); hrp.Transparency = 0.5; hrp.CanCollide = false end
                end
            end
        end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp and hrp.Size == Vector3.new(20, 20, 20) then hrp.Size = Vector3.new(2, 2, 1); hrp.Transparency = 1; hrp.CanCollide = true end
            end
        end
    end)
end})

-- ================= [ 4. MOUVEMENT & PHYSIQUE ] =================
local tMove = win:CreateTab("Mouvement", 4483362458)
tMove:CreateSlider({Name = "Vitesse", Range = {16, 500}, Increment = 1, Suffix = "studs", CurrentValue = 16, Flag = "speed", Callback = function(v) State.WalkSpeed = v; local hum = getHum(); if hum then hum.WalkSpeed = v end end})
tMove:CreateSlider({Name = "Force de Saut", Range = {50, 500}, Increment = 1, Suffix = "studs", CurrentValue = 50, Flag = "jump", Callback = function(v) State.JumpPower = v; local hum = getHum(); if hum then hum.UseJumpPower = true; hum.JumpPower = v end end})
tMove:CreateToggle({Name = "Noclip", CurrentValue = false, Flag = "noclip", Callback = function(v) State.Noclip = v end})
tMove:CreateToggle({Name = "Infinite Jump", CurrentValue = false, Flag = "infjump", Callback = function(v) State.InfJump = v end})
tMove:CreateToggle({Name = "SpinBot (Tourner)", CurrentValue = false, Flag = "spinbot", Callback = function(v) State.SpinBot = v end})

local flyBV, flyBG
tMove:CreateToggle({Name = "Fly (Voler)", CurrentValue = false, Flag = "fly", Callback = function(v)
    State.Fly = v
    local char = getChar(); local hrp = char and char:FindFirstChild("HumanoidRootPart"); local hum = char and char:FindFirstChildOfClass("Humanoid")
    if v and hrp and hum then
        flyBV = Instance.new("BodyVelocity", hrp); flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5); flyBV.Velocity = Vector3.zero
        flyBG = Instance.new("BodyGyro", hrp); flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5); flyBG.P = 1e4; hum.PlatformStand = true
        task.spawn(function()
            while State.Fly do
                task.wait()
                if not hrp or not hrp.Parent then break end
                local cam = Workspace.CurrentCamera; local move = Vector3.zero
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
                flyBV.Velocity = move * State.FlySpeed; flyBG.CFrame = cam.CFrame
            end
        end)
    else
        if flyBV then flyBV:Destroy() end; if flyBG then flyBG:Destroy() end; if hum then hum.PlatformStand = false end
    end
end})

-- ================= [ 5. FARM & AUTO ] =================
local tFarm = win:CreateTab("Farm & Auto", 4483362458)
tFarm:CreateToggle({Name = "Auto-Farm Coins", CurrentValue = false, Flag = "autofarm", Callback = function(v)
    State.AutoFarm = v
    task.spawn(function()
        while State.AutoFarm do
            task.wait(0.3)
            local hrp = getHRP()
            if hrp then
                local nearest, dist = nil, math.huge
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if (obj.Name == "Coin" or obj.Name == "CoinBag") and obj:IsA("BasePart") then
                        local d = (obj.Position - hrp.Position).Magnitude
                        if d < dist then dist = d; nearest = obj end
                    end
                end
                if nearest then pcall(function() hrp.CFrame = nearest.CFrame + Vector3.new(0, 3, 0) end) end
            end
        end
    end)
end})

tFarm:CreateToggle({Name = "Auto-Collect (Ramasser auto)", CurrentValue = false, Flag = "autocollect", Callback = function(v)
    State.AutoCollect = v
    task.spawn(function()
        while State.AutoCollect do
            task.wait(0.1)
            local bp = LP:FindFirstChild("Backpack"); local char = getChar()
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj:FindFirstChild("Handle") and char then
                    pcall(function() obj.Handle.CFrame = char.HumanoidRootPart.CFrame end)
                end
            end
        end
    end)
end})

tFarm:CreateButton({Name = "Anti-AFK (Activé)", Callback = function()
    local VirtualUser = game:GetService("VirtualUser")
    LP.Idled:Connect(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end)
    Rayfield:Notify({Title = "Anti-AFK", Content = "Activé !", Duration = 2})
end})

-- ================= [ 6. INVENTAIRE & GUI ] =================
local tInv = win:CreateTab("Inventaire", 4483362458)
tInv:CreateButton({Name = "Voir l'inventaire de tous", Callback = function()
    local msg = ""
    for _, p in pairs(Players:GetPlayers()) do
        local bp = p:FindFirstChild("Backpack"); local tools = {}
        if bp then for _, t in pairs(bp:GetChildren()) do if t:IsA("Tool") then table.insert(tools, t.Name) end end end
        msg = msg .. p.Name .. ": " .. table.concat(tools, ", ") .. "\n"
    end
    Rayfield:Notify({Title = "Inventaires", Content = msg, Duration = 10})
end})
tInv:CreateButton({Name = "Drop tout mon inventaire", Callback = function()
    local bp = LP:FindFirstChild("Backpack")
    if bp then for _, t in pairs(bp:GetChildren()) do if t:IsA("Tool") and t.Name ~= "Knife" and t.Name ~= "Gun" then t.Parent = Workspace end end end
end})
tInv:CreateButton({Name = "Ouvrir le Shop (GUI)", Callback = function()
    local gui = LP.PlayerGui
    for _, v in pairs(gui:GetDescendants()) do
        if v:IsA("TextButton") and (v.Text:lower():find("shop") or v.Name:lower():find("shop")) then
            pcall(function() firesignal(v.MouseButton1Click) end)
        end
    end
end})
tInv:CreateButton({Name = "Claim les rewards quotidiens", Callback = function()
    for _, v in pairs(LP.PlayerGui:GetDescendants()) do
        if v:IsA("TextButton") and (v.Text:lower():find("claim") or v.Text:lower():find("reward")) then
            pcall(function() if firesignal then firesignal(v.MouseButton1Click) else v:Activate() end end)
        end
    end
end})

-- ================= [ 7. SERVEUR & JEU ] =================
local tServ = win:CreateTab("Serveur", 4483362458)
tServ:CreateButton({Name = "Copier le JobID", Callback = function()
    if setclipboard then setclipboard(game.JobId); Rayfield:Notify({Title = "Copié", Content = "JobID dans le presse-papier", Duration = 2}) end
end})
tServ:CreateButton({Name = "Rejoindre le serveur (JobID)", Callback = function()
    local id = ""; if getclipboard then id = getclipboard() end
    if id and #id > 10 then pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, id, LP) end) end
end})
tServ:CreateButton({Name = "Server Hop (Serveur aléatoire)", Callback = function()
    pcall(function()
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
        local res = HttpService:JSONDecode(game:HttpGet(url)); local servers = {}
        for _, s in pairs(res.data) do if s.playing < s.maxPlayers and s.id ~= game.JobId then table.insert(servers, s.id) end end
        if #servers > 0 then game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, servers[math.random(1,#servers)], LP) end
    end)
end})
tServ:CreateButton({Name = "Kick (Quitter le jeu)", Callback = function() LP:Kick("Merci d'avoir utilisé MM2 Ultimate !") end})

-- ================= [ 8. CRÉDITS & INFOS ] =================
local tInfo = win:CreateTab("Infos", 4483362458)
local timePlayed = 0
tInfo:CreateLabel("Menu créé par DeepSeek")
tInfo:CreateLabel("Fonctionne avec Delta / Wave")
task.spawn(function() while task.wait(1) do timePlayed = timePlayed + 1 end end)
tInfo:CreateButton({Name = "Afficher le temps de jeu", Callback = function()
    local mins = math.floor(timePlayed / 60); local secs = timePlayed % 60
    Rayfield:Notify({Title = "Temps", Content = mins .. "m " .. secs .. "s", Duration = 3})
end})

-- ================= [ LOOPS GLOBAUX ] =================
RunService.Stepped:Connect(function()
    local char = LP.Character; if not char then return end
    if State.Noclip then for _, p in pairs(char:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end end
    if State.SpinBot then local hrp = char:FindFirstChild("HumanoidRootPart"); if hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(45), 0) end end
end)

UserInputService.JumpRequest:Connect(function() if State.InfJump then local hum = getHum(); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end end)

LP.CharacterAdded:Connect(function(c)
    task.wait(1)
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = State.WalkSpeed; hum.UseJumpPower = true; hum.JumpPower = State.JumpPower end
end)

Rayfield:Notify({Title = "ULTIMATE GOD MODE", Content = "Le plus gros menu MM2 est chargé !", Duration = 5})
