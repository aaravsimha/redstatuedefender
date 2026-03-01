-- StatSystem.lua
-- Manages entity health and damage

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StatLevels = require(ReplicatedStorage.Modules:WaitForChild("StatLevels"))

local StatSystem = {}

-- Store entity data
local entityData = {}

-- Create entity with stats
function StatSystem.CreateEntity(instance, entityType, levelName)
	local level = StatLevels.GetLevel(levelName)
	
	-- Store entity data
	entityData[instance] = {
		Type = entityType,
		Level = level,
		MaxHealth = level.Health,
		CurrentHealth = level.Health,
		Damage = level.Damage,
		Alive = true
	}
	
	-- Add health display (BillboardGui)
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "HealthDisplay"
	billboard.Size = UDim2.new(0, 100, 0, 30)
	billboard.StudsOffset = Vector3.new(0, 3, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = instance
	
	local healthBar = Instance.new("Frame")
	healthBar.Name = "HealthBar"
	healthBar.Size = UDim2.new(1, 0, 1, 0)
	healthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	healthBar.BorderSizePixel = 0
	healthBar.Parent = billboard
	
	local healthText = Instance.new("TextLabel")
	healthText.Name = "HealthText"
	healthText.Size = UDim2.new(1, 0, 1, 0)
	healthText.BackgroundTransparency = 1
	healthText.Text = tostring(level.Health) .. "/" .. tostring(level.Health)
	healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
	healthText.TextSize = 14
	healthText.Font = Enum.Font.Gotham
	healthText.Parent = billboard
	
	-- Update health display
	StatSystem.UpdateHealthDisplay(instance)
	
	return entityData[instance]
end

-- Apply damage to entity
function StatSystem.DamageEntity(instance, damage)
	if not entityData[instance] or not entityData[instance].Alive then
		return false
	end
	
	local data = entityData[instance]
	data.CurrentHealth = math.max(0, data.CurrentHealth - damage)
	
	-- Update health display
	StatSystem.UpdateHealthDisplay(instance)
	
	-- Check if entity is dead
	if data.CurrentHealth <= 0 then
		data.Alive = false
		StatSystem.RemoveEntity(instance)
		return true -- Entity died
	end
	
	return false -- Entity still alive
end

-- Update health display
function StatSystem.UpdateHealthDisplay(instance)
	if not entityData[instance] then return end
	
	local data = entityData[instance]
	local billboard = instance:FindFirstChild("HealthDisplay")
	if not billboard then return end
	
	local healthBar = billboard:FindFirstChild("HealthBar")
	local healthText = billboard:FindFirstChild("HealthText")
	
	if healthBar and healthText then
		local healthPercent = data.CurrentHealth / data.MaxHealth
		healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
		
		-- Color based on health
		if healthPercent > 0.6 then
			healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Green
		elseif healthPercent > 0.3 then
			healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 0) -- Yellow
		else
			healthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Red
		end
		
		healthText.Text = math.ceil(data.CurrentHealth) .. "/" .. data.MaxHealth
	end
end

-- Get entity data
function StatSystem.GetEntityData(instance)
	return entityData[instance]
end

-- Remove entity
function StatSystem.RemoveEntity(instance)
	if entityData[instance] then
		entityData[instance] = nil
	end
	
	-- Clean up instance
	if instance and instance.Parent then
		instance:Destroy()
	end
end

-- Check if entity is alive
function StatSystem.IsAlive(instance)
	return entityData[instance] and entityData[instance].Alive or false
end

return StatSystem
