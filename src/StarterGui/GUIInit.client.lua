-- GUIInit.client.lua
-- Creates the GUI structure and buttons

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Wait for RemoteEvent and modules
local SpawnEntityEvent = ReplicatedStorage.Events:WaitForChild("SpawnEntity")
local EntityConfig = require(ReplicatedStorage.Modules:WaitForChild("EntityConfig"))

local screenGui = script.Parent

-- Create main frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "SpawnButtonsFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 300)
mainFrame.Position = UDim2.new(0, 10, 0, 10)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

-- Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "Spawn Entities"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Allies Frame
local alliesFrame = Instance.new("Frame")
alliesFrame.Name = "AlliesFrame"
alliesFrame.Size = UDim2.new(0.48, 0, 1, -50)
alliesFrame.Position = UDim2.new(0, 5, 0, 45)
alliesFrame.BackgroundTransparency = 1
alliesFrame.Parent = mainFrame

local alliesLabel = Instance.new("TextLabel")
alliesLabel.Name = "AlliesLabel"
alliesLabel.Size = UDim2.new(1, 0, 0, 25)
alliesLabel.BackgroundTransparency = 1
alliesLabel.Text = "Allies"
alliesLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
alliesLabel.TextSize = 18
alliesLabel.Font = Enum.Font.Gotham
alliesLabel.Parent = alliesFrame

-- Enemies Frame
local enemiesFrame = Instance.new("Frame")
enemiesFrame.Name = "EnemiesFrame"
enemiesFrame.Size = UDim2.new(0.48, 0, 1, -50)
enemiesFrame.Position = UDim2.new(0.52, 0, 0, 45)
enemiesFrame.BackgroundTransparency = 1
enemiesFrame.Parent = mainFrame

local enemiesLabel = Instance.new("TextLabel")
enemiesLabel.Name = "EnemiesLabel"
enemiesLabel.Size = UDim2.new(1, 0, 0, 25)
enemiesLabel.BackgroundTransparency = 1
enemiesLabel.Text = "Enemies"
enemiesLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
enemiesLabel.TextSize = 18
enemiesLabel.Font = Enum.Font.Gotham
enemiesLabel.Parent = enemiesFrame

-- Create buttons function
local function createButton(name, text, color, position, parent)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(1, -10, 0, 40)
	button.Position = position
	button.BackgroundColor3 = color
	button.Text = text
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextSize = 16
	button.Font = Enum.Font.Gotham
	button.Parent = parent
	
	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 4)
	btnCorner.Parent = button
	
	return button
end

-- Create ally buttons
local allyWeakBtn = createButton("AllyWeak", "Spawn Weak Ally", Color3.fromRGB(50, 150, 255), UDim2.new(0, 5, 0, 30), alliesFrame)
local allyMediumBtn = createButton("AllyMedium", "Spawn Medium Ally", Color3.fromRGB(50, 150, 255), UDim2.new(0, 5, 0, 75), alliesFrame)
local allyStrongBtn = createButton("AllyStrong", "Spawn Strong Ally", Color3.fromRGB(50, 150, 255), UDim2.new(0, 5, 0, 120), alliesFrame)

-- Create enemy buttons
local enemyWeakBtn = createButton("EnemyWeak", "Spawn Weak Enemy", Color3.fromRGB(255, 50, 50), UDim2.new(0, 5, 0, 30), enemiesFrame)
local enemyMediumBtn = createButton("EnemyMedium", "Spawn Medium Enemy", Color3.fromRGB(255, 50, 50), UDim2.new(0, 5, 0, 75), enemiesFrame)
local enemyStrongBtn = createButton("EnemyStrong", "Spawn Strong Enemy", Color3.fromRGB(255, 50, 50), UDim2.new(0, 5, 0, 120), enemiesFrame)

-- Connect button events
allyWeakBtn.MouseButton1Click:Connect(function()
	print("Button clicked: Spawn Weak Ally")
	SpawnEntityEvent:FireServer(EntityConfig.Types.ALLY, "Weak")
end)

allyMediumBtn.MouseButton1Click:Connect(function()
	print("Button clicked: Spawn Medium Ally")
	SpawnEntityEvent:FireServer(EntityConfig.Types.ALLY, "Medium")
end)

allyStrongBtn.MouseButton1Click:Connect(function()
	print("Button clicked: Spawn Strong Ally")
	SpawnEntityEvent:FireServer(EntityConfig.Types.ALLY, "Strong")
end)

enemyWeakBtn.MouseButton1Click:Connect(function()
	print("Button clicked: Spawn Weak Enemy")
	SpawnEntityEvent:FireServer(EntityConfig.Types.ENEMY, "Weak")
end)

enemyMediumBtn.MouseButton1Click:Connect(function()
	print("Button clicked: Spawn Medium Enemy")
	SpawnEntityEvent:FireServer(EntityConfig.Types.ENEMY, "Medium")
end)

enemyStrongBtn.MouseButton1Click:Connect(function()
	print("Button clicked: Spawn Strong Enemy")
	SpawnEntityEvent:FireServer(EntityConfig.Types.ENEMY, "Strong")
end)

print("GUI initialized and buttons connected")
