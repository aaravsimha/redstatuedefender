-- StatLevels.lua
-- Defines the 3 stat tiers for entities

local StatLevels = {}

-- Define stat tiers
StatLevels.WEAK = {
	Name = "Weak",
	Health = 50,
	Damage = 10
}

StatLevels.MEDIUM = {
	Name = "Medium",
	Health = 100,
	Damage = 20
}

StatLevels.STRONG = {
	Name = "Strong",
	Health = 200,
	Damage = 40
}

-- Get stat level by name
function StatLevels.GetLevel(levelName)
	if levelName == "Weak" then
		return StatLevels.WEAK
	elseif levelName == "Medium" then
		return StatLevels.MEDIUM
	elseif levelName == "Strong" then
		return StatLevels.STRONG
	end
	return StatLevels.WEAK -- Default to weak
end

-- Get all levels
function StatLevels.GetAllLevels()
	return {StatLevels.WEAK, StatLevels.MEDIUM, StatLevels.STRONG}
end

return StatLevels
