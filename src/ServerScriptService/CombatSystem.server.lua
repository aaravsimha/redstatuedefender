-- CombatSystem.server.lua
-- Handles automatic combat between allies and enemies

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local StatSystem = require(ReplicatedStorage.Modules:WaitForChild("StatSystem"))
local EntityConfig = require(ReplicatedStorage.Modules:WaitForChild("EntityConfig"))

-- Combat settings
local ATTACK_RANGE = 25 -- Distance to detect enemies (increased so they find each other at center)
local ATTACK_COOLDOWN = 1 -- Seconds between attacks
local MOVE_SPEED = 6 -- Movement speed towards target (slightly faster)
local CENTER_POSITION = Vector3.new(0, 3, 0) -- Center point where entities should meet

-- Store attack cooldowns
local attackCooldowns = {}

-- Get closest enemy to entity
local function getClosestEnemy(entity, entityData)
	local closestEnemy = nil
	local closestDistance = ATTACK_RANGE
	
	local entitiesFolder = Workspace:FindFirstChild("Entities")
	if not entitiesFolder then return nil end
	
	for _, potentialEnemy in ipairs(entitiesFolder:GetChildren()) do
		-- Handle both models and parts
		local enemyPart = nil
		if potentialEnemy:IsA("Model") then
			enemyPart = potentialEnemy:FindFirstChild(potentialEnemy:GetAttribute("PrimaryPart") or "MainPart") or potentialEnemy:FindFirstChildOfClass("BasePart")
		elseif potentialEnemy:IsA("BasePart") then
			enemyPart = potentialEnemy
		end
		
		if enemyPart and enemyPart ~= entity then
			local enemyData = StatSystem.GetEntityData(enemyPart)
			
			-- Check if it's an enemy (opposite type)
			if enemyData and enemyData.Alive then
				if entityData.Type == EntityConfig.Types.ALLY and enemyData.Type == EntityConfig.Types.ENEMY then
					local distance = (entity.Position - enemyPart.Position).Magnitude
					if distance < closestDistance then
						closestDistance = distance
						closestEnemy = enemyPart
					end
				elseif entityData.Type == EntityConfig.Types.ENEMY and enemyData.Type == EntityConfig.Types.ALLY then
					local distance = (entity.Position - enemyPart.Position).Magnitude
					if distance < closestDistance then
						closestDistance = distance
						closestEnemy = enemyPart
					end
				end
			end
		end
	end
	
	return closestEnemy, closestDistance
end

-- Move entity towards target
local function moveTowardsTarget(entity, target)
	local bodyVelocity = entity:FindFirstChild("BodyVelocity")
	if not bodyVelocity then return end
	
	local targetPos = target.Position
	local entityPos = entity.Position
	local direction = (targetPos - entityPos)
	
	-- Only move horizontally (X and Z), keep Y for gravity
	local horizontalDirection = Vector3.new(direction.X, 0, direction.Z).Unit
	bodyVelocity.Velocity = horizontalDirection * MOVE_SPEED
end

-- Move entity towards center
local function moveTowardsCenter(entity)
	local bodyVelocity = entity:FindFirstChild("BodyVelocity")
	if not bodyVelocity then return end
	
	local centerPos = CENTER_POSITION
	local entityPos = entity.Position
	local direction = (centerPos - entityPos)
	
	-- Only move horizontally (X and Z), keep Y for gravity
	local horizontalDirection = Vector3.new(direction.X, 0, direction.Z).Unit
	bodyVelocity.Velocity = horizontalDirection * MOVE_SPEED
end

-- Stop entity movement
local function stopMovement(entity)
	local bodyVelocity = entity:FindFirstChild("BodyVelocity")
	if bodyVelocity then
		bodyVelocity.Velocity = Vector3.new(0, 0, 0)
	end
end

-- Attack target
local function attackTarget(attacker, target)
	local attackerData = StatSystem.GetEntityData(attacker)
	if not attackerData then return end
	
	-- Check cooldown
	local cooldownKey = attacker
	if attackCooldowns[cooldownKey] and tick() - attackCooldowns[cooldownKey] < ATTACK_COOLDOWN then
		return
	end
	
	-- Apply damage
	local killed = StatSystem.DamageEntity(target, attackerData.Damage)
	
	-- Update cooldown
	attackCooldowns[cooldownKey] = tick()
	
	-- Visual feedback (flash) - use spawn to avoid blocking
	spawn(function()
		if target:IsA("BasePart") then
			local originalColor = target.Color
			target.Color = Color3.fromRGB(255, 255, 255)
			task.wait(0.1)
			if target.Parent then
				target.Color = originalColor
			end
		end
	end)
	
	if killed then
		print(attackerData.Type .. " (" .. attackerData.Level.Name .. ") defeated enemy!")
	end
end

-- Main combat loop
RunService.Heartbeat:Connect(function()
	local entitiesFolder = Workspace:FindFirstChild("Entities")
	if not entitiesFolder then return end
	
	for _, entityModel in ipairs(entitiesFolder:GetChildren()) do
		-- Handle both models and parts
		local entity = nil
		if entityModel:IsA("Model") then
			entity = entityModel:FindFirstChild(entityModel:GetAttribute("PrimaryPart") or "MainPart") or entityModel:FindFirstChildOfClass("BasePart")
		elseif entityModel:IsA("BasePart") then
			entity = entityModel
		end
		
		if entity then
			local entityData = StatSystem.GetEntityData(entity)
			
			if entityData and entityData.Alive then
				-- Find closest enemy
				local closestEnemy, distance = getClosestEnemy(entity, entityData)
				
				if closestEnemy then
					-- If close enough, attack
					if distance <= 4 then
						stopMovement(entity)
						attackTarget(entity, closestEnemy)
					else
						-- Move towards enemy
						moveTowardsTarget(entity, closestEnemy)
					end
				else
					-- No enemy found, move towards center to meet enemies
					local distanceToCenter = (entity.Position - CENTER_POSITION).Magnitude
					if distanceToCenter > 2 then
						-- Not at center yet, move towards it
						moveTowardsCenter(entity)
					else
						-- At center, wait for enemies
						stopMovement(entity)
					end
				end
			end
		end
	end
end)
