# Connect Rojo to Roblox Studio - Quick Guide

## ✅ Rojo Server is Running!

The Rojo server has been started in the background. Follow these steps to connect:

## Step-by-Step Connection

### 1. Open Roblox Studio
- Open or create a new **Baseplate** place

### 2. Connect to Rojo
1. Click the **Plugins** tab in Studio
2. Look for the **Rojo** button in the toolbar (or find it in the Plugins menu)
3. Click **Rojo** → **Connect**
4. Enter the connection URL: `localhost:34872`
   - (If that doesn't work, try: `127.0.0.1:34872`)
5. Click **Connect**

### 3. Sync Your Project
1. Once connected (you'll see a green indicator), click **Rojo** → **Sync**
2. All your game files will be imported into Studio!

### 4. Test Your Game
1. Click the **Play** button
2. You should see the GUI with spawn buttons appear
3. Click buttons to spawn entities and watch them fight!

## What You'll See After Syncing

- **ServerScriptService**: Contains EntitySpawner, CombatSystem, and StatSystem
- **StarterGui**: Contains MainGUI with spawn buttons
- **ReplicatedStorage**: Contains Modules (StatLevels, EntityConfig) and Events
- **Workspace**: Contains SpawnPoints (blue for allies, red for enemies)

## Troubleshooting

**Can't connect?**
- Make sure the Rojo server is still running (check the terminal)
- Try restarting the server: Stop it (Ctrl+C) and run `rojo serve` again
- Make sure you're using the correct port (usually 34872)

**Files not appearing?**
- Click **Sync** again
- Check the Output window in Studio for errors
- Make sure you're in the correct place (not a template)

**Buttons don't work?**
- Make sure you clicked **Play** (not just opened the place)
- Check the Output window for any script errors

## Need to Restart the Server?

If you need to restart the Rojo server, run this in a terminal:
```powershell
cd "C:\Sangram Coding\Copy Helper\roblox-game"
C:\Users\sangr\AppData\Local\rojo\rojo.exe serve
```

Happy coding! 🎮
