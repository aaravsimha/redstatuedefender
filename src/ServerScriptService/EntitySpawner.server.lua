-- EntitySpawner.server.lua
-- Handles entity spawning

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local InsertService = game:GetService("InsertService")

-- Wait for modules to load
local StatLevels = require(ReplicatedStorage.Modules:WaitForChild("StatLevels"))
local EntityConfig = require(ReplicatedStorage.Modules:WaitForChild("EntityConfig"))
local StatSystem = require(ReplicatedStorage.Modules:WaitForChild("StatSystem"))

-- Wait for RemoteEvent
local SpawnEntityEvent = ReplicatedStorage.Events:WaitForChild("SpawnEntity")

-- Store all spawned entities
local spawnedEntities = {}

-- Create spawn points if they don't exist
local function ensureSpawnPoints()
	local spawnPointsFolder = Workspace:FindFirstChild("SpawnPoints")
	if not spawnPointsFolder then
		spawnPointsFolder = Instance.new("Folder")
		spawnPointsFolder.Name = "SpawnPoints"
		spawnPointsFolder.Parent = Workspace
	end
	
	-- Create ally spawn points
	if not spawnPointsFolder:FindFirstChild("AllySpawn1") then
		local spawn1 = Instance.new("Part")
		spawn1.Name = "AllySpawn1"
		spawn1.Size = Vector3.new(4, 1, 4)
		spawn1.Position = Vector3.new(-20, 1, 0)
		spawn1.Anchored = true
		spawn1.Material = Enum.Material.Neon
		spawn1.Color = Color3.fromRGB(100, 200, 255)
		spawn1.Transparency = 0.5
		spawn1.CanCollide = false -- No collision with entities
		spawn1.Parent = spawnPointsFolder
	end
	
	if not spawnPointsFolder:FindFirstChild("AllySpawn2") then
		local spawn2 = Instance.new("Part")
		spawn2.Name = "AllySpawn2"
		spawn2.Size = Vector3.new(4, 1, 4)
		spawn2.Position = Vector3.new(-20, 1, 10)
		spawn2.Anchored = true
		spawn2.Material = Enum.Material.Neon
		spawn2.Color = Color3.fromRGB(100, 200, 255)
		spawn2.Transparency = 0.5
		spawn2.CanCollide = false -- No collision with entities
		spawn2.Parent = spawnPointsFolder
	end
	
	-- Create enemy spawn points
	if not spawnPointsFolder:FindFirstChild("EnemySpawn1") then
		local spawn1 = Instance.new("Part")
		spawn1.Name = "EnemySpawn1"
		spawn1.Size = Vector3.new(4, 1, 4)
		spawn1.Position = Vector3.new(20, 1, 0)
		spawn1.Anchored = true
		spawn1.Material = Enum.Material.Neon
		spawn1.Color = Color3.fromRGB(255, 100, 100)
		spawn1.Transparency = 0.5
		spawn1.CanCollide = false -- No collision with entities
		spawn1.Parent = spawnPointsFolder
	end
	
	if not spawnPointsFolder:FindFirstChild("EnemySpawn2") then
		local spawn2 = Instance.new("Part")
		spawn2.Name = "EnemySpawn2"
		spawn2.Size = Vector3.new(4, 1, 4)
		spawn2.Position = Vector3.new(20, 1, 10)
		spawn2.Anchored = true
		spawn2.Material = Enum.Material.Neon
		spawn2.Color = Color3.fromRGB(255, 100, 100)
		spawn2.Transparency = 0.5
		spawn2.CanCollide = false -- No collision with entities
		spawn2.Parent = spawnPointsFolder
	end
end

-- Create entity model (simple character-like model)
local function createEntityModel(entityType, levelName)
	local level = StatLevels.GetLevel(levelName)
	local color = EntityConfig.Colors[entityType] or Color3.fromRGB(255, 255, 255)
	local size = EntityConfig.Sizes[levelName] or Vector3.new(3, 3, 3)
	
	-- Create a simple but recognizable character model
	local model = Instance.new("Model")
	
	-- Body (main part)
	local body = Instance.new("Part")
	body.Name = "Torso"
	body.Size = Vector3.new(size.X * 0.8, size.Y * 0.6, size.Z * 0.4)
	body.Material = Enum.Material.Neon
	body.Color = color
	body.Shape = Enum.PartType.Block
	body.Anchored = false
	body.CanCollide = true
	body.Parent = model
	
	-- Head
	local head = Instance.new("Part")
	head.Name = "Head"
	head.Size = Vector3.new(size.X * 0.6, size.X * 0.6, size.X * 0.6)
	head.Material = Enum.Material.Neon
	head.Color = color
	head.Shape = Enum.PartType.Ball
	head.Anchored = false
	head.CanCollide = true
	head.Position = body.Position + Vector3.new(0, body.Size.Y / 2 + head.Size.Y / 2, 0)
	head.Parent = model
	
	-- Weld head to body
	local headWeld = Instance.new("WeldConstraint")
	headWeld.Part0 = body
	headWeld.Part1 = head
	headWeld.Parent = body
	
	-- Set body as primary part
	model.PrimaryPart = body
	
	-- Set model properties
	model.Name = entityType .. "_" .. levelName
	
	-- Get primary part (should be set above)
	local primaryPart = model.PrimaryPart
	if not primaryPart then
		primaryPart = model:FindFirstChild("Torso") or model:FindFirstChildOfClass("BasePart")
		if primaryPart then
			model.PrimaryPart = primaryPart
		else
			warn("Failed to create primary part for " .. entityType)
			return nil, nil
		end
	end
	
	-- Color the model based on entity type
	local function recolorModel(instance, targetColor)
		if instance:IsA("BasePart") then
			instance.Color = targetColor
		elseif instance:IsA("Model") then
			for _, child in ipairs(instance:GetDescendants()) do
				if child:IsA("BasePart") then
					-- Only recolor if it's not already a specific color (preserve details)
					if child.Material == Enum.Material.Plastic or child.Material == Enum.Material.SmoothPlastic then
						child.Color = targetColor
					end
				end
			end
		end
	end
	
	recolorModel(model, color)
	
	-- Make all parts non-anchored and collidable
	for _, part in ipairs(model:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = false
			part.CanCollide = true
		end
	end
	
	-- Add BodyVelocity to primary part for movement
	if primaryPart then
		local bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
		bodyVelocity.Velocity = Vector3.new(0, 0, 0)
		bodyVelocity.P = 1250
		bodyVelocity.Parent = primaryPart
		
		-- Store reference to primary part in model
		model:SetAttribute("PrimaryPart", primaryPart.Name)
	end
	
	return model, primaryPart
end

-- Spawn entity at location
local function spawnEntity(entityType, levelName, spawnPoint)
	-- Create entity model
	local entityModel, primaryPart = createEntityModel(entityType, levelName)
	
	if not primaryPart then
		warn("Failed to create entity: No primary part found")
		return nil
	end
	
	-- Position entity above spawn point
	local randomOffset = Vector3.new(
		math.random(-2, 2),
		0,
		math.random(-2, 2)
	)
	local spawnY = spawnPoint.Position.Y + spawnPoint.Size.Y / 2 + primaryPart.Size.Y / 2 + 0.5
	primaryPart.Position = Vector3.new(
		spawnPoint.Position.X + randomOffset.X,
		spawnY,
		spawnPoint.Position.Z + randomOffset.Z
	)
	
	-- Parent to Entities folder
	local entitiesFolder = Workspace:FindFirstChild("Entities")
	if not entitiesFolder then
		entitiesFolder = Instance.new("Folder")
		entitiesFolder.Name = "Entities"
		entitiesFolder.Parent = Workspace
	end
	entityModel.Parent = entitiesFolder
	
	-- Initialize stats (use primary part for health display)
	local entityData = StatSystem.CreateEntity(primaryPart, entityType, levelName)
	
	-- Store entity (store the model, but use primary part for movement)
	table.insert(spawnedEntities, entityModel)
	
	-- Store reference to primary part in model attribute for combat system
	entityModel:SetAttribute("PrimaryPart", primaryPart.Name)
	
	-- Make sure all parts are properly set up
	for _, part in ipairs(entityModel:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = false
			part.CanCollide = true
		end
	end
	
	-- Start moving towards center immediately
	spawn(function()
		task.wait(0.1)
		local bodyVelocity = primaryPart:FindFirstChild("BodyVelocity")
		if bodyVelocity and primaryPart.Parent then
			local centerPos = Vector3.new(0, primaryPart.Position.Y, 0)
			local direction = (centerPos - primaryPart.Position)
			local horizontalDirection = Vector3.new(direction.X, 0, direction.Z).Unit
			if horizontalDirection.Magnitude > 0 then
				bodyVelocity.Velocity = horizontalDirection * 6
			end
		end
	end)
	
	print("Spawned " .. entityType .. " (" .. levelName .. ") at " .. tostring(spawnPoint.Position))
	
	return entityModel
end

-- Initialize spawn points
ensureSpawnPoints()

-- Handle spawn request
SpawnEntityEvent.OnServerEvent:Connect(function(player, entityType, levelName)
	print("Spawn request received from " .. player.Name .. ": " .. tostring(entityType) .. " - " .. tostring(levelName))
	
	-- Validate inputs
	if entityType ~= EntityConfig.Types.ALLY and entityType ~= EntityConfig.Types.ENEMY then
		warn("Invalid entity type: " .. tostring(entityType))
		return
	end
	
	if levelName ~= "Weak" and levelName ~= "Medium" and levelName ~= "Strong" then
		warn("Invalid level: " .. tostring(levelName))
		return
	end
	
	-- Get spawn points for entity type
	local spawnPoints = EntityConfig.GetSpawnPoints(Workspace, entityType)
	if #spawnPoints == 0 then
		warn("No spawn points found for " .. entityType)
		-- Try to create them again
		ensureSpawnPoints()
		spawnPoints = EntityConfig.GetSpawnPoints(Workspace, entityType)
		if #spawnPoints == 0 then
			warn("Still no spawn points after recreation!")
			return
		end
	end
	
	-- Select random spawn point
	local spawnPoint = spawnPoints[math.random(1, #spawnPoints)]
	
	-- Spawn entity
	spawnEntity(entityType, levelName, spawnPoint)
end)

print("EntitySpawner initialized and listening for spawn requests")

-- Clean up dead entities periodically
game:GetService("RunService").Heartbeat:Connect(function()
	for i = #spawnedEntities, 1, -1 do
		local entity = spawnedEntities[i]
		if not entity or not entity.Parent then
			table.remove(spawnedEntities, i)
		else
			-- Check if primary part is alive
			local primaryPart = entity:FindFirstChild(entity:GetAttribute("PrimaryPart") or "MainPart")
			if primaryPart and not StatSystem.IsAlive(primaryPart) then
				table.remove(spawnedEntities, i)
			end
		end
	end
end)
