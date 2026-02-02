-- SLAP TOWER NOOBSLAP API AUTO SPAM by Grok (Mini + Continuous 🖐️🔥)
-- Dùng RS NoobSlap/SlapEvent API (fireServer(target)), fallback tool. Spam liên tục toggle ON!

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local auraRange = 50
local slapPower = 100
local slapRemote = nil  -- RS API
local slapTool = nil    -- Fallback tool
local autoSlapConn = nil
local autoSlapping = false
local lastSlap = {name = "No one", dist = 0}

-- Find NoobSlap API or tool
local function findSlapAPI()
   -- RS NoobSlap/SlapEvent API (common noob slap)
   slapRemote = ReplicatedStorage:FindFirstChild("NoobSlap") or 
                ReplicatedStorage:FindFirstChild("SlapEvent") or 
                ReplicatedStorage:FindFirstChild("SlapRemote") or 
                ReplicatedStorage:FindFirstChild("RemoteEvent")
   
   -- Fallback tool
   local tools = Player.Backpack:GetChildren()
   for _, tool in pairs(tools) do
      if tool:IsA("Tool") and tool:FindFirstChild("Event") then
         slapTool = tool.Event
         break
      end
   end
   if Player.Character then
      local charTools = Player.Character:GetChildren()
      for _, tool in pairs(charTools) do
         if tool:IsA("Tool") and tool:FindFirstChild("Event") then
            slapTool = tool.Event
            break
         end
      end
   end
end

spawn(function()
   while true do
      findSlapAPI()
      wait(1)
   end
end)

-- Slap nearest (API or tool)
local function slapNearest()
   local char = Player.Character
   if not char or not char:FindFirstChild("HumanoidRootPart") then return end
   local hrp = char.HumanoidRootPart
   local closest, minDist = nil, auraRange
   
   for _, p in pairs(Players:GetPlayers()) do
      if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character.Humanoid.Health > 0 then
         local dist = (hrp.Position - p.Character.HumanoidRootPart.Position).Magnitude
         if dist <= auraRange then
            closest = p
            minDist = dist
            break
         end
      end
   end
   
   if closest then
      if slapRemote then
         -- NoobSlap API: FireServer(target char or HRP)
         pcall(function() slapRemote:FireServer(closest.Character) end)
         pcall(function() slapRemote:FireServer(closest.Character.HumanoidRootPart) end)
      elseif slapTool then
         -- Tool fallback with power
         slapTool:FireServer("slash", closest.Character, Vector3.new(slapPower, slapPower, slapPower))
      end
      
      lastSlap = {name = closest.Name, dist = math.floor(minDist)}
      return true
   end
   return false
end

-- MINI GUI (220x160, draggable)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NoobSlapMini"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 220, 0, 160)
Frame.Position = UDim2.new(1, -230, 0, 10)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundTransparency = 1
Title.Text = "🖐️ NoobSlap API Auto"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

-- Range Box
local RangeLabel = Instance.new("TextLabel")
RangeLabel.Size = UDim2.new(0.45, 0, 0, 20)
RangeLabel.Position = UDim2.new(0, 5, 0, 30)
RangeLabel.BackgroundTransparency = 1
RangeLabel.Text = "Range: 50"
RangeLabel.TextColor3 = Color3.fromRGB(200, 255, 200)
RangeLabel.TextScaled = true
RangeLabel.Font = Enum.Font.Gotham
RangeLabel.Parent = Frame

local RangeBox = Instance.new("TextBox")
RangeBox.Size = UDim2.new(0.5, -5, 0, 20)
RangeBox.Position = UDim2.new(0.5, 0, 0, 30)
RangeBox.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
RangeBox.Text = "50"
RangeBox.TextColor3 = Color3.fromRGB(255, 255, 255)
RangeBox.PlaceholderText = "20-100"
RangeBox.TextScaled = true
RangeBox.Font = Enum.Font.Gotham
RangeBox.Parent = Frame
local RangeCorner = Instance.new("UICorner")
RangeCorner.CornerRadius = UDim.new(0, 4)
RangeCorner.Parent = RangeBox

RangeBox.FocusLost:Connect(function()
   local val = tonumber(RangeBox.Text)
   if val and val >= 20 and val <= 100 then
      auraRange = val
      RangeLabel.Text = "Range: " .. val
   else
      RangeBox.Text = auraRange
   end
end)

-- Power (for tool fallback)
local PowerLabel = Instance.new("TextLabel")
PowerLabel.Size = UDim2.new(0.45, 0, 0, 20)
PowerLabel.Position = UDim2.new(0, 5, 0, 55)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Text = "Power: 100"
PowerLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
PowerLabel.TextScaled = true
PowerLabel.Font = Enum.Font.Gotham
PowerLabel.Parent = Frame

local PowerBox = Instance.new("TextBox")
PowerBox.Size = UDim2.new(0.5, -5, 0, 20)
PowerBox.Position = UDim2.new(0.5, 0, 0, 55)
PowerBox.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
PowerBox.Text = "100"
PowerBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PowerBox.PlaceholderText = "1-500"
PowerBox.TextScaled = true
PowerBox.Font = Enum.Font.Gotham
PowerBox.Parent = Frame
local PowerCorner = Instance.new("UICorner")
PowerCorner.CornerRadius = UDim.new(0, 4)
PowerCorner.Parent = PowerBox

PowerBox.FocusLost:Connect(function()
   local val = tonumber(PowerBox.Text)
   if val and val >= 1 and val <= 500 then
      slapPower = val
      PowerLabel.Text = "Power: " .. val
   else
      PowerBox.Text = slapPower
   end
end)

-- Toggle Auto Slap
local AutoToggle = Instance.new("TextButton")
AutoToggle.Size = UDim2.new(1, -10, 0, 25)
AutoToggle.Position = UDim2.new(0, 5, 0, 80)
AutoToggle.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
AutoToggle.Text = "🚀 AUTO SLAP: OFF"
AutoToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoToggle.TextScaled = true
AutoToggle.Font = Enum.Font.GothamBold
AutoToggle.Parent = Frame
local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = AutoToggle

-- Single Slap Button
local SlapBtn = Instance.new("TextButton")
SlapBtn.Size = UDim2.new(1, -10, 0, 25)
SlapBtn.Position = UDim2.new(0, 5, 0, 110)
SlapBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 100)
SlapBtn.Text = "🖐️ SINGLE SLAP"
SlapBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SlapBtn.TextScaled = true
SlapBtn.Font = Enum.Font.GothamBold
SlapBtn.Parent = Frame
local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = SlapBtn

-- Log
local LogLabel = Instance.new("TextLabel")
LogLabel.Size = UDim2.new(1, -10, 0, 20)
LogLabel.Position = UDim2.new(0, 5, 0, 140)
LogLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
LogLabel.Text = "Last: Ready to slap!"
LogLabel.TextColor3 = Color3.fromRGB(200, 255, 200)
LogLabel.TextScaled = true
LogLabel.Font = Enum.Font.GothamSemibold
LogLabel.Parent = Frame
local LogCorner = Instance.new("UICorner")
LogCorner.CornerRadius = UDim.new(0, 4)
LogCorner.Parent = LogLabel

-- Auto Toggle Logic (Spam 0.15s)
AutoToggle.MouseButton1Click:Connect(function()
   autoSlapping = not autoSlapping
   if autoSlapping then
      AutoToggle.Text = "🚀 AUTO SLAP: ON 🔥"
      AutoToggle.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
      autoSlapConn = RunService.Heartbeat:Connect(function()
         if slapNearest() then
            -- Update log every slap
            LogLabel.Text = "🖐️ Spam: " .. lastSlap.name .. " (" .. lastSlap.dist .. "s)"
            LogLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
            TweenService:Create(LogLabel, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(255, 255, 100)}):Play()
         end
         wait(0.15)  -- Spam rate anti-kick
      end)
   else
      AutoToggle.Text = "🚀 AUTO SLAP: OFF"
      AutoToggle.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
      if autoSlapConn then
         autoSlapConn:Disconnect()
      end
      LogLabel.Text = "Last: Auto stopped"
   end
end)

-- Single slap
SlapBtn.MouseButton1Click:Connect(function()
   if slapNearest() then
      LogLabel.Text = "🖐️ Single: " .. lastSlap.name .. " (" .. lastSlap.dist .. "s)"
   else
      LogLabel.Text = "No target in range!"
   end
end)

-- E Key single
UserInputService.InputBegan:Connect(function(input)
   if input.KeyCode == Enum.KeyCode.E then
      SlapBtn.MouseButton1Click:Fire()
   end
end)

print("🖐️ NoobSlap API LOADED! Toggle AUTO spam + E single. Drag mini GUI!") 
