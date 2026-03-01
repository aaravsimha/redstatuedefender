# Quick Start Guide

## ✅ Rojo Installation Complete!

Rojo has been successfully installed to:
- **Location**: `C:\Users\sangr\AppData\Local\rojo\rojo.exe`
- **Version**: 7.6.1

## Next Steps

### 1. Install Rojo Plugin in Roblox Studio

1. Open **Roblox Studio**
2. Go to the **Plugins** tab
3. Search for "Rojo" in the Toolbox
4. Click **Install** on the Rojo plugin

### 2. Start Rojo Server

Open a terminal in the `roblox-game` folder and run:

```powershell
cd "C:\Sangram Coding\Copy Helper\roblox-game"
rojo serve
```

You should see:
```
Rojo server listening on 0.0.0.0:34872
```

**Keep this terminal open!** The server needs to keep running.

### 3. Connect in Roblox Studio

1. In Roblox Studio, click the **Plugins** tab
2. Click **Rojo** → **Connect**
3. Enter: `localhost:34872` (or the port shown in your terminal)
4. Click **Connect**

### 4. Sync Your Project

1. Once connected, click **Rojo** → **Sync**
2. All your game files will be synced into Studio!

### 5. Test Your Game

1. Click the **Play** button in Studio
2. You should see the GUI with spawn buttons
3. Click buttons to spawn allies and enemies
4. Watch them fight automatically!

## Troubleshooting

**Rojo command not found:**
- Use the full path: `C:\Users\sangr\AppData\Local\rojo\rojo.exe serve`
- Or restart your terminal after adding to PATH

**Connection fails:**
- Make sure `rojo serve` is running
- Check the port number matches
- Try restarting both Rojo server and Studio

**Files not syncing:**
- Click **Sync** again in Studio
- Make sure you're connected (green indicator)
- Check the Output window for errors

## Useful Commands

```powershell
# Start Rojo server
rojo serve

# Check Rojo version
rojo --version

# Build project (for deployment)
rojo build -o game.rbxl
```

Happy coding! 🎮
