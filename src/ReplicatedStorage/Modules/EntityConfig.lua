-- EntityConfig.lua
-- Configuration for entity types and their properties

local EntityConfig = {}

-- Entity types
EntityConfig.Types = {
	ALLY = "Ally",
	ENEMY = "Enemy"
}

-- Entity colors
EntityConfig.Colors = {
	Ally = Color3.fromRGB(100, 200, 255), -- Light blue
	Enemy = Color3.fromRGB(255, 100, 100)  -- Light red
}

-- Entity sizes (can be customized per level)
EntityConfig.Sizes = {
	Weak = Vector3.new(2, 2, 2),
	Medium = Vector3.new(3, 3, 3),
	Strong = Vector3.new(4, 4, 4)
}

-- Model asset IDs (using popular free models from Roblox)
-- Ally: Knight model (will be colored blue)
-- Enemy: Same model (will be colored red)
EntityConfig.ModelAssets = {
	Ally = 48474294, -- Knight model
	Enemy = 48474294  -- Same model, different color
}

-- Get spawn points for entity type
function EntityConfig.GetSpawnPoints(workspace, entityType)
	local spawnPointsFolder = workspace:FindFirstChild("SpawnPoints")
	if not spawnPointsFolder then
		return {}
	end
	
	local spawnPoints = {}
	for _, spawnPoint in ipairs(spawnPointsFolder:GetChildren()) do
		if entityType == EntityConfig.Types.ALLY and string.find(spawnPoint.Name, "Ally") then
			table.insert(spawnPoints, spawnPoint)
		elseif entityType == EntityConfig.Types.ENEMY and string.find(spawnPoint.Name, "Enemy") then
			table.insert(spawnPoints, spawnPoint)
		end
	end
	
	return spawnPoints
end

return EntityConfig
