local Player = game:GetService("Players")
local LocalPlayer = Player.LocalPlayer
local PlayerName = LocalPlayer.Name
local vim = game:service("VirtualInputManager")
local TycoonName 
local cango
for _, tycoon in pairs(game:GetService("Workspace").Tycoon.Tycoons:GetChildren()) do
    if tycoon:FindFirstChild("Owner") and tostring(tycoon.Owner.Value) == PlayerName then
        TycoonName = tycoon.Name 
        warn('// 找到玩家大亨 '.. TycoonName)
        break
    end
end
local Success, failed = pcall(function()
local PlayerTycoon = game:GetService("Workspace").Tycoon.Tycoons[TycoonName]
end)
if not Success then
    warn("// 未能找到玩家大亨请确保您加载并拥有大亨！")
    end
local PlayerTycoon = game:GetService("Workspace").Tycoon.Tycoons[TycoonName]
getgenv().ButtonPressAmmount = 1
getgenv().WaitBeforeCollect = 0
getgenv().WaitAfterCollect = 0.6
getgenv().IgnoreRebirthButtons = false
local partsToIgnore = {
    "Javelin Giver",
    "AWP Giver",
    "Auto Collect Gamepass",
    "2x Cash Gamepass",
    "2x Health Armor",
    "Speedy Oil Extractor",
    "FAMAS Group Gun",
    "GTE Shirt",
    "10k Shield Health Gamepass",
    "Speedy Humvee",
    "AbramsX Tank",
    "Barrett M82 Giver",
    "Boxer CRV Giver",
    "Camo Customizer Giver",
    "Desert Eagle Giver",
    "Tactical JLTV Giver",
    "WW2 US Army Pack Giver",
    "Mi24 Helicopter",
    "Explosive Sniper Giver",
    "FAL Heavy Giver",
    "Boxer CRV",
    'JLTV',
    "M1117 Guardian",
    "M142 HIMARS",
    "Pantsir S1",
    "A-10 Air Strike Giver",
    "Gunship",
    "Lazar 3 APC",
    "Barrett M82",
    "KA-52 Alligator",
    "Mi24 Hind",
    "UH-60 Black Hawk",
    "KA-52 Alligator",
    "Eurocopter Tiger",
    "AH-64 Apache",
    "Boxer CRV",
    "JLTV",
    "SURC",
    "Vietnam River Boat",
    "KSG 12 Giver",
    "PP19 Bizon Giver",
}
local RebirthButtons = {
    "Boats [3 Rebirths]",
    "Drone [5 Rebirths]",
    "Helicopters [3 Rebirths]",
    "Planes [7 Rebirths]",
    "Tank Unlock Rebirth 6",
    "Vietnam Unlock Rebirth 4",
    "WW2 [4 Rebirths]",
    "Missile Silo Start",
    "Easter Egg [10 Rebirths]",
}
local collectorPosition = PlayerTycoon.Essentials["Oil Collector"].Collector.Display.Part.CFrame.Position
local success, part = pcall(function()
    return PlayerTycoon.Essentials["Oil Collector"].Collector.Display.Part
end)

if success and part then
    collectorPosition = part.CFrame.Position
else
    warn("找不到集油器零件")
end
local function moveAndSend(cframe, key)
    LocalPlayer.Character.HumanoidRootPart.CFrame = cframe
    task.wait(1.5)
    repeat LocalPlayer.Character.HumanoidRootPart.CFrame = cframe
        LocalPlayer.Character.HumanoidRootPart.CFrame = cframe
        wait(0.1)
    until (LocalPlayer.Character.HumanoidRootPart.Position - collectorPosition).Magnitude <= 1 or 50 or 20 or 10
    vim:SendKeyEvent(true, key, false, game)
    task.wait(1.5)
    vim:SendKeyEvent(false, key, false, game)
    task.wait(5)
end 
local actions = {
    {CFrame.new(69.41250610351562, 105.25658416748047, 3436.249267578125), 'E'},
    {CFrame.new(collectorPosition), 'E'},
    {CFrame.new(78.37213134765625, 105.25657653808594, -2062.473876953125), 'E'},
    {CFrame.new(collectorPosition), 'E'},
    {CFrame.new(-27.435659408569336, 49.34040069580078, -418.55621337890625), 'E'},
    {CFrame.new(collectorPosition), 'E'},
    {CFrame.new(-14.359360694885254, 49.34040069580078, 700.2596435546875), 'E'},
    {CFrame.new(collectorPosition), 'E'},
}

local OpenUI = Instance.new("ScreenGui") 
local ImageButton = Instance.new("ImageButton") 
local UICorner = Instance.new("UICorner") 
OpenUI.Name = "OpenUI" 
OpenUI.Parent = game:GetService("CoreGui") 
OpenUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling 
ImageButton.Parent = OpenUI 
ImageButton.BackgroundColor3 = Color3.fromRGB(105, 105, 105) 
ImageButton.BackgroundTransparency = 0.8
ImageButton.Position = UDim2.new(0.9, 0, 0.1, 0) 
ImageButton.Size = UDim2.new(0, 50, 0, 50) 
ImageButton.Image = "rbxassetid://14369638300" 
ImageButton.Draggable = true 
ImageButton.Transparency = 1
UICorner.CornerRadius = UDim.new(0, 200) 
UICorner.Parent = ImageButton 
ImageButton.MouseButton1Click:Connect(function()
	local vim = game:service("VirtualInputManager")
	vim:SendKeyEvent(true, "J", false, game)
	local vim = game:service("VirtualInputManager")
	vim:SendKeyEvent(false, "J", false, game)
end)

local UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/XT114514/rbx/main/vape.lua"))()
local win = UILib:Window("TnineHub脚本--战争大亨",Color3.fromRGB(0, 255, 0), Enum.KeyCode.J)

local tab = win:Tab("主要功能")
local tab2 = win:Tab("自动功能")
local tab3 = win:Tab("传送功能")

tab:Dropdown("基地传送",{"Alpha","Bravo","Charlie","Delta","Echo", "Foxtrot", "Golf","Hotel","Kilo", "Lima", "Omega", "Romeo","Sierra","Tango","Victor","Zulu"}, function(Value)
game:GetService("Players").LocalPlayer.Character:MoveTo(workspace.Tycoon.TycoonFloor[Value].Position)
end)

tab:Button("飞行", function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
end)

tab:Textbox("自定义范围",true, function(value)
    print(value)
_G.HeadSize = value
_G.Disabled = true
game:GetService('RunService').RenderStepped:connect(function()
if _G.Disabled then
for i,v in next, game:GetService('Players'):GetPlayers() do
if v.Name ~= game:GetService('Players').LocalPlayer.Name then
pcall(function()
v.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize,_G.HeadSize,_G.HeadSize)
v.Character.HumanoidRootPart.Transparency = 0.7
v.Character.HumanoidRootPart.BrickColor = BrickColor.new("Really blue")
v.Character.HumanoidRootPart.Material = "Neon"
v.Character.HumanoidRootPart.CanCollide = false
end)
end
end
end
end)
end)

tab:Button("传送到空投", function()
local Folder = workspace["Game Systems"]
local player = game.Players.LocalPlayer.Character.HumanoidRootPart


for _, Child in ipairs(Folder:GetDescendants()) do
	if Child.Name:match("Airdrop_") then 
		player.CFrame = Child.MainPart.CFrame
end
end
end)

tab2:Toggle("自动建造", false, function(value)
    getgenv().AutoPlay = value
    while getgenv().AutoPlay do task.wait()
        if PlayerTycoon.CurrencyToCollect.Value == 0 then
            cango = false
            game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(PlayerTycoon.PurchasedObjects:FindFirstChild("Oil 1").PromptDisplay.CFrame.Position)
            task.wait(0.5)
			vim:SendKeyEvent(true, 'E', false, game)
			task.wait(0.5)
			vim:SendKeyEvent(false, 'E', false, game)
            task.wait(3)
        elseif PlayerTycoon.CurrencyToCollect.Value >= 0 then
          warn("[Debug]: User have more then 0 cash")
          cango = true
        end
        if cango == true then
         task.wait(tonumber(getgenv().WaitBeforeCollect))
         local CashCollectorPart = PlayerTycoon.Essentials.CashCollector.CFrame.Position
         local CashCollectorPart2 = PlayerTycoon.Essentials.CashCollector2.CFrame.Position
         CashCollectorPart = CashCollectorPart + Vector3.new(0, 5, 0)
         if PlayerTycoon.PurchasedObjects:FindFirstChild("Oil Drill 1") then
             game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(CashCollectorPart)
             task.wait(0.5)
             CashCollectorPart2 = CashCollectorPart2 + Vector3.new(0, 5, 0)
             game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(CashCollectorPart2)
         else
             game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(CashCollectorPart)
         end
         for i= 1,tonumber(getgenv().ButtonPressAmmount) do task.wait(0.5)
            local partsToTeleportTo = {}
            for _, model in pairs(PlayerTycoon.UnpurchasedButtons:GetChildren()) do
                if model:IsA("Model") then
                    for _, part in pairs(model:GetChildren()) do
                        if part.Name == "Part" then
                            local ignore = false
                            for _, name in pairs(partsToIgnore) do
                                if part.Parent.Name == name then
                                    ignore = true
                                elseif getgenv().IgnoreRebirthButtons then
                                    for _, name in pairs(RebirthButtons) do
                                        if part.Parent.Name == name then
                                            ignore = true
                                            break
                                        end
                                    end
                                end
                            end
                            if not ignore then
                                table.insert(partsToTeleportTo, part)
                            end
                        end
                    end
                end
            end
            if #partsToTeleportTo > 0 then
                local randomPart = partsToTeleportTo[math.random(1, #partsToTeleportTo)]
                local newPosition = randomPart.CFrame.Position
                newPosition = newPosition + Vector3.new(0, 5, 0)
                game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(newPosition)
            end
         end
         task.wait(tonumber(getgenv().WaitAfterCollect))
        end
    end
end)

tab2:Toggle("自动重生", false, function(value)
    getgenv().AutoRebirth = value
    while getgenv().AutoRebirth do task.wait(1)
        game:GetService("ReplicatedStorage"):WaitForChild("RebirthEVT"):FireServer()
    end
end)

tab2:Toggle("自动收集油桶", false, function(value)
     getgenv().AutoBarrel = value
    while getgenv().AutoBarrel do task.wait()
        for _, action in ipairs(actions) do 
            task.wait(3)
            moveAndSend(action[1], action[2])
        end
    end
end)

tab2:Toggle("自动收集金钱", false, function(value)
     getgenv().autoCollect = value
    while getgenv().autoCollect do task.wait(1)
        local CashCollectorPart = PlayerTycoon.Essentials.CashCollector.CFrame.Position
        local CashCollectorPart2 = PlayerTycoon.Essentials.CashCollector2.CFrame.Position
        CashCollectorPart = CashCollectorPart + Vector3.new(0, 5, 0)
        if PlayerTycoon.PurchasedObjects:FindFirstChild("Oil Drill 1") then
            game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(CashCollectorPart)
            task.wait(0.5)
            CashCollectorPart2 = CashCollectorPart2 + Vector3.new(0, 5, 0)
            game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(CashCollectorPart2)
        else
            game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(CashCollectorPart)
        end
    end
end)

tab3:Button("传送自己的基地", function()
function getTycoon()
    game:GetService("Players").LocalPlayer.Character:MoveTo(workspace.Tycoon.Tycoons[game:GetService("Players").LocalPlayer.leaderstats.Team.Value].Essentials.Spawn.Position)
end
getTycoon()
end)

tab3:Button("传送旗帜", function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(73.22032928466797, 47.9999885559082, 191.06993103027344)
end)

tab3:Button("传送油桶1", function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9.748652458190918, 48.662540435791016, 700.2245483398438)
end)

tab3:Button("传送油桶2", function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(76.48243713378906, 105.25657653808594, -2062.3896484375)
end)

tab3:Button("传送油桶3", function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-28.840208053588867, 49.34040069580078, -416.9921569824219)
end)

tab3:Button("传送油桶4", function()
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(69.48390197753906, 105.25657653808594, 3434.9033203125)
end)