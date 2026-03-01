# Red Statue Defenders: Sandbox - Roblox Game

A Roblox sandbox game where you can spawn allies and enemies with different stat levels and watch them automatically fight each other.

## Features

- **GUI Spawn Buttons**: Spawn allies and enemies with 3 different stat levels (Weak, Medium, Strong)
- **Stat System**: Each entity has health and damage stats that vary by level
- **Auto-Combat**: Entities automatically detect and attack enemies
- **Visual Health Bars**: Real-time health display above each entity
- **Fixed Spawn Points**: Allies spawn on the left, enemies on the right

## Setup Instructions

### Prerequisites

1. **Install Rojo**: Download and install Rojo from [https://rojo.space/docs/installation](https://rojo.space/docs/installation)
2. **Install Roblox Studio**: Make sure you have Roblox Studio installed
3. **Install Rojo Plugin**: Install the Rojo plugin in Roblox Studio from the Roblox plugin page

### Step 1: Install Rojo

**Windows:**
```powershell
# Using Scoop
scoop install rojo

# Or download from: https://github.com/rojo-rbx/rojo/releases
```

**Mac/Linux:**
```bash
# Using Homebrew
brew install rojo

# Or download from: https://github.com/rojo-rbx/rojo/releases
```

### Step 2: Install Rojo Plugin in Roblox Studio

1. Open Roblox Studio
2. Go to the **Plugins** tab
3. Search for "Rojo" in the Toolbox
4. Click "Install" on the Rojo plugin

### Step 3: Sync the Project

1. Open a terminal/command prompt in the `roblox-game` folder:
   ```bash
   cd roblox-game
   ```

2. Start the Rojo server:
   ```bash
   rojo serve
   ```
   
   You should see output like:
   ```
   Rojo server listening on 0.0.0.0:34872
   ```
   
   **Keep this terminal window open** - the server needs to keep running!

3. In Roblox Studio:
   - Open or create a new Baseplate place
   - Click the **Plugins** tab
   - Click **Rojo** → **Connect**
   - Enter the connection URL (usually `localhost:34872` or the port shown in terminal)
   - Click **Connect**

4. Once connected, click **Rojo** → **Sync** to sync all files into your place
   
   **Note:** If you make changes to files, you can click **Sync** again to update the place. The Rojo server must stay running.

### Step 4: Test the Game

1. Click the **Play** button in Roblox Studio
2. You should see the GUI with spawn buttons appear
3. Click the buttons to spawn entities
4. Watch as allies and enemies automatically fight!

## Project Structure

```
roblox-game/
├── default.project.json          # Rojo project configuration
├── src/
│   ├── ServerScriptService/      # Server-side scripts
│   │   ├── EntitySpawner.server.lua
│   │   ├── CombatSystem.server.lua
│   │   └── StatSystem.server.lua
│   ├── StarterGui/               # Client-side GUI
│   │   └── Buttons/              # Button scripts
│   ├── ReplicatedStorage/        # Shared modules
│   │   └── Modules/
│   │       ├── StatLevels.lua
│   │       └── EntityConfig.lua
│   └── Workspace/                # Spawn points (auto-created)
└── README.md
```

## Stat Levels

- **Weak**: 50 Health, 10 Damage
- **Medium**: 100 Health, 20 Damage
- **Strong**: 200 Health, 40 Damage

## Customization

You can customize the game by editing:

- **StatLevels.lua**: Change health and damage values
- **EntityConfig.lua**: Change colors, sizes, spawn point names
- **CombatSystem.server.lua**: Adjust attack range, cooldown, movement speed
- **default.project.json**: Modify spawn point positions

## Troubleshooting

**Rojo connection fails:**
- Make sure `rojo serve` is running
- Check that the port number matches in Studio
- Try restarting both Rojo server and Studio

**Buttons don't appear:**
- Make sure you synced the project (Rojo → Sync)
- Check that the GUI scripts are LocalScripts (they should be automatically)

**Entities don't spawn:**
- Check the Output window in Studio for error messages
- Verify spawn points exist in Workspace/SpawnPoints
- Make sure RemoteEvent exists in ReplicatedStorage/Events

**Combat not working:**
- Check that entities are being created with stats
- Verify CombatSystem.server.lua is running (check Output)
- Make sure entities are in the Workspace/Entities folder

## Next Steps

- Add more entity types
- Implement wave-based spawning
- Add currency/resource system
- Create upgrade system
- Add special abilities
- Implement team-based gameplay
